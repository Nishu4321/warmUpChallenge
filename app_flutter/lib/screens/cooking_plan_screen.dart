import 'package:flutter/material.dart';
import 'package:app_client/app_client.dart';
import 'package:intl/intl.dart';
import '../main.dart';

class CookingPlanScreen extends StatefulWidget {
  const CookingPlanScreen({super.key});

  @override
  State<CookingPlanScreen> createState() => _CookingPlanScreenState();
}

class _CookingPlanScreenState extends State<CookingPlanScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  
  bool _isLoading = false;
  String? _errorMessage;
  CookingPlan? _currentPlan;
  List<CookingPlan> _recentPlans = [];
  
  // Instruction progress state per meal
  final Map<String, Set<int>> _completedInstructions = {
    'Breakfast': {},
    'Lunch': {},
    'Dinner': {},
  };

  final _dayController = TextEditingController(text: 'A busy work day, need quick high-protein meals');
  final _budgetController = TextEditingController(text: '25.00');
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _fetchRecentPlans();
  }

  @override
  void dispose() {
    _tabController.dispose();
    _dayController.dispose();
    _budgetController.dispose();
    super.dispose();
  }

  Future<void> _fetchRecentPlans() async {
    try {
      final plans = await client.cookingPlan.getRecentPlans();
      if (!mounted) return;
      setState(() {
        _recentPlans = plans;
        if (_currentPlan == null && plans.isNotEmpty) {
          _selectPlan(plans.first);
        }
      });
    } catch (e) {
      debugPrint('Failed to load recent plans: $e');
    }
  }

  void _selectPlan(CookingPlan plan) {
    setState(() {
      _currentPlan = plan;
      _completedInstructions['Breakfast']!.clear();
      _completedInstructions['Lunch']!.clear();
      _completedInstructions['Dinner']!.clear();
      _dayController.text = plan.dayDescription;
      _budgetController.text = plan.budgetLimit.toStringAsFixed(2);
    });
  }

  Future<void> _generatePlan() async {
    if (!_formKey.currentState!.validate()) return;
    
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    final dayDesc = _dayController.text.trim();
    final budgetLimit = double.tryParse(_budgetController.text.trim()) ?? 20.0;

    try {
      final plan = await client.cookingPlan.generateCookingPlan(dayDesc, budgetLimit);
      if (!mounted) return;
      setState(() {
        _currentPlan = plan;
        _isLoading = false;
        // Reset checklist
        _completedInstructions['Breakfast']!.clear();
        _completedInstructions['Lunch']!.clear();
        _completedInstructions['Dinner']!.clear();
      });
      _fetchRecentPlans();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('AI Cooking Plan Generated! 🍳'),
          backgroundColor: Colors.teal,
          behavior: SnackBarBehavior.floating,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorMessage = 'Could not generate plan: $e';
      });
    }
  }

  Future<void> _toggleGroceryItem(String itemName, bool isBought) async {
    final planId = _currentPlan?.id;
    if (planId == null) return;

    // Optimistically update
    setState(() {
      if (_currentPlan != null) {
        final updatedList = _currentPlan!.groceryList.map((item) {
          if (item.name == itemName) {
            return GroceryItem(
              name: item.name,
              estimatedCost: item.estimatedCost,
              isBought: isBought,
            );
          }
          return item;
        }).toList();
        _currentPlan!.groceryList = updatedList;
      }
    });

    try {
      final updatedPlan = await client.cookingPlan.toggleGroceryItem(planId, itemName, isBought);
      if (updatedPlan != null && mounted) {
        setState(() {
          _currentPlan = updatedPlan;
        });
      }
    } catch (e) {
      debugPrint('Failed to sync grocery status: $e');
    }
  }

  void _toggleInstructionStep(String mealType, int index) {
    setState(() {
      final completed = _completedInstructions[mealType]!;
      if (completed.contains(index)) {
        completed.remove(index);
      } else {
        completed.add(index);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A), // Slate 900
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            // Elegant Header
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'AI Culinary Planner',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                            letterSpacing: -0.5,
                            shadows: [
                              Shadow(
                                color: Colors.amber.withOpacity(0.3),
                                offset: const Offset(0, 2),
                                blurRadius: 4,
                              )
                            ],
                          ),
                        ),
                        Text(
                          'Tailored cooking & budgeting assistant',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.blueGrey[400],
                          ),
                        ),
                      ],
                    ),
                    if (_recentPlans.isNotEmpty)
                      IconButton(
                        icon: const Icon(Icons.history, color: Colors.amber, size: 28),
                        tooltip: 'Recent Plans',
                        onPressed: _showRecentPlansSheet,
                      ),
                  ],
                ),
              ),
            ),

            // Input Form
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        const Color(0xFF1E293B), // Slate 800
                        const Color(0xFF1E293B).withOpacity(0.8),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: Colors.blueGrey[700]!, width: 1),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 12,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.all(20),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'How does your day look?',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.blueGrey[200],
                          ),
                        ),
                        const SizedBox(height: 10),
                        TextFormField(
                          controller: _dayController,
                          maxLines: 2,
                          style: const TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            hintText: 'e.g., Working late, low energy, vegetarian ingredients only...',
                            hintStyle: TextStyle(color: Colors.blueGrey[500]),
                            fillColor: const Color(0xFF0F172A),
                            filled: true,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide.none,
                            ),
                            contentPadding: const EdgeInsets.all(16),
                          ),
                          validator: (v) => v == null || v.trim().isEmpty ? 'Please describe your day' : null,
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              flex: 2,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Budget Limit (\$)',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.blueGrey[200],
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  TextFormField(
                                    controller: _budgetController,
                                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                    style: const TextStyle(color: Colors.amber, fontWeight: FontWeight.bold),
                                    decoration: InputDecoration(
                                      prefixIcon: const Icon(Icons.attach_money, color: Colors.amber),
                                      fillColor: const Color(0xFF0F172A),
                                      filled: true,
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(16),
                                        borderSide: BorderSide.none,
                                      ),
                                      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                                    ),
                                    validator: (v) {
                                      if (v == null || v.isEmpty) return 'Required';
                                      if (double.tryParse(v) == null) return 'Invalid amount';
                                      return null;
                                    },
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              flex: 3,
                              child: Padding(
                                padding: const EdgeInsets.only(top: 28),
                                child: ElevatedButton.icon(
                                  onPressed: _isLoading ? null : _generatePlan,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.amber[600],
                                    foregroundColor: Colors.black,
                                    padding: const EdgeInsets.symmetric(vertical: 18),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    elevation: 4,
                                    shadowColor: Colors.amber.withOpacity(0.4),
                                  ),
                                  icon: _isLoading
                                      ? const SizedBox(
                                          width: 20,
                                          height: 20,
                                          child: CircularProgressIndicator(strokeWidth: 2, color: Colors.black),
                                        )
                                      : const Icon(Icons.auto_awesome),
                                  label: Text(
                                    _isLoading ? 'Cooking Up...' : 'Generate Plan',
                                    style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // Loading / Error HUD
            if (_isLoading)
              SliverFillRemaining(
                hasScrollBody: false,
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const CircularProgressIndicator(color: Colors.amber),
                      const SizedBox(height: 16),
                      Text(
                        'AI is selecting recipes...',
                        style: TextStyle(color: Colors.blueGrey[300], fontSize: 16),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Checking grocery prices & budget...',
                        style: TextStyle(color: Colors.blueGrey[500], fontSize: 13),
                      ),
                    ],
                  ),
                ),
              )
            else if (_errorMessage != null)
              SliverToBoxAdapter(
                child: Container(
                  margin: const EdgeInsets.all(16),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.redAccent.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.redAccent.withOpacity(0.5)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.error_outline, color: Colors.redAccent),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          _errorMessage!,
                          style: const TextStyle(color: Colors.redAccent),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else if (_currentPlan == null)
              SliverFillRemaining(
                hasScrollBody: false,
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.restaurant_menu, size: 64, color: Colors.blueGrey[600]),
                      const SizedBox(height: 16),
                      Text(
                        'No plan generated yet',
                        style: TextStyle(color: Colors.blueGrey[400], fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Describe your day and tap Generate Plan above!',
                        style: TextStyle(color: Colors.blueGrey[500], fontSize: 14),
                      ),
                    ],
                  ),
                ),
              )
            else ...[
              // Budget Feasibility HUD
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: _buildBudgetHUD(),
                ),
              ),

              // Meal Planner (Breakfast, Lunch, Dinner Tabs)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Menu & Cooking Tasks',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.blueGrey[200],
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFF1E293B),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: TabBar(
                          controller: _tabController,
                          indicator: BoxDecoration(
                            color: Colors.amber,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          labelColor: Colors.black,
                          unselectedLabelColor: Colors.blueGrey[300],
                          indicatorSize: TabBarIndicatorSize.tab,
                          labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                          tabs: const [
                            Tab(text: 'Breakfast'),
                            Tab(text: 'Lunch'),
                            Tab(text: 'Dinner'),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        height: 380,
                        decoration: BoxDecoration(
                          color: const Color(0xFF1E293B),
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: Colors.blueGrey[800]!),
                        ),
                        padding: const EdgeInsets.all(20),
                        child: TabBarView(
                          controller: _tabController,
                          children: [
                            _buildMealPlanDetails(_currentPlan!.breakfast, 'Breakfast'),
                            _buildMealPlanDetails(_currentPlan!.lunch, 'Lunch'),
                            _buildMealPlanDetails(_currentPlan!.dinner, 'Dinner'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Substitutions Panel
              if (_currentPlan!.substitutions.isNotEmpty)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Smart Ingredient Substitutions',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.blueGrey[200],
                          ),
                        ),
                        const SizedBox(height: 8),
                        ..._currentPlan!.substitutions.map((sub) => _buildSubstitutionCard(sub)),
                      ],
                    ),
                  ),
                ),

              // Grocery list
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Grocery Checklist',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.blueGrey[200],
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFF1E293B),
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: Colors.blueGrey[800]!),
                        ),
                        padding: const EdgeInsets.all(12),
                        child: ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: _currentPlan!.groceryList.length,
                          itemBuilder: (context, index) {
                            final item = _currentPlan!.groceryList[index];
                            return CheckboxListTile(
                              value: item.isBought,
                              activeColor: Colors.amber,
                              checkColor: Colors.black,
                              title: Text(
                                item.name,
                                style: TextStyle(
                                  color: item.isBought ? Colors.blueGrey[500] : Colors.white,
                                  decoration: item.isBought ? TextDecoration.lineThrough : null,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              subtitle: Text(
                                '\$${item.estimatedCost.toStringAsFixed(2)}',
                                style: const TextStyle(color: Colors.amber, fontSize: 12),
                              ),
                              onChanged: (val) {
                                if (val != null) {
                                  _toggleGroceryItem(item.name, val);
                                }
                              },
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 40)),
            ]
          ],
        ),
      ),
    );
  }

  Widget _buildBudgetHUD() {
    final plan = _currentPlan!;
    final spent = plan.estimatedTotalCost;
    final limit = plan.budgetLimit;
    final percent = limit > 0 ? (spent / limit) : 0.0;
    
    Color hudColor = Colors.greenAccent;
    IconData hudIcon = Icons.check_circle_outline;
    String textStatus = 'Under Budget';
    
    if (plan.budgetStatus == 'over_budget') {
      hudColor = Colors.redAccent;
      hudIcon = Icons.warning_amber_rounded;
      textStatus = 'Over Budget';
    } else if (plan.budgetStatus == 'tight') {
      hudColor = Colors.orangeAccent;
      hudIcon = Icons.hourglass_empty;
      textStatus = 'Tight Budget';
    }

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: hudColor.withOpacity(0.4), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: hudColor.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          )
        ]
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(hudIcon, color: hudColor, size: 24),
                  const SizedBox(width: 8),
                  Text(
                    textStatus,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: hudColor,
                    ),
                  ),
                ],
              ),
              Text(
                '\$${spent.toStringAsFixed(2)} / \$${limit.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              )
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: percent.clamp(0.0, 1.0),
              backgroundColor: Colors.blueGrey[700],
              valueColor: AlwaysStoppedAnimation<Color>(hudColor),
              minHeight: 10,
            ),
          ),
          if (plan.budgetStatus == 'over_budget') ...[
            const SizedBox(height: 10),
            Text(
              '⚠️ Swap items in the grocery list using substitutions below to stay under budget!',
              style: TextStyle(color: Colors.red[300], fontSize: 12),
              textAlign: TextAlign.center,
            ),
          ]
        ],
      ),
    );
  }

  Widget _buildMealPlanDetails(Meal meal, String mealType) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                meal.name,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.blueGrey[700],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(Icons.timer_outlined, size: 14, color: Colors.amber),
                  const SizedBox(width: 4),
                  Text(
                    meal.prepTime,
                    style: const TextStyle(color: Colors.amber, fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Expanded(
          child: DefaultTabController(
            length: 2,
            child: Column(
              children: [
                TabBar(
                  indicatorColor: Colors.amber,
                  labelColor: Colors.amber,
                  unselectedLabelColor: Colors.blueGrey[400],
                  tabs: const [
                    Tab(text: 'Ingredients'),
                    Tab(text: 'Instructions'),
                  ],
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: TabBarView(
                    children: [
                      // Ingredients List
                      ListView.builder(
                        itemCount: meal.ingredients.length,
                        physics: const BouncingScrollPhysics(),
                        itemBuilder: (context, idx) {
                          final ing = meal.ingredients[idx];
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4.0),
                            child: Row(
                              children: [
                                const Icon(Icons.restaurant, size: 14, color: Colors.amber),
                                const SizedBox(width: 10),
                                Text(ing, style: const TextStyle(color: Colors.white, fontSize: 14)),
                              ],
                            ),
                          );
                        },
                      ),
                      // Instructions checklist
                      ListView.builder(
                        itemCount: meal.instructions.length,
                        physics: const BouncingScrollPhysics(),
                        itemBuilder: (context, idx) {
                          final step = meal.instructions[idx];
                          final isDone = _completedInstructions[mealType]!.contains(idx);
                          return InkWell(
                            onTap: () => _toggleInstructionStep(mealType, idx),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 6.0),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(
                                    isDone ? Icons.check_circle : Icons.radio_button_unchecked,
                                    color: isDone ? Colors.greenAccent : Colors.blueGrey[400],
                                    size: 20,
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      step,
                                      style: TextStyle(
                                        color: isDone ? Colors.blueGrey[400] : Colors.white,
                                        decoration: isDone ? TextDecoration.lineThrough : null,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSubstitutionCard(Substitution sub) {
    return Card(
      color: const Color(0xFF1E293B),
      margin: const EdgeInsets.only(bottom: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.blueGrey[800]!),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.amber.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.swap_horiz, color: Colors.amber),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(
                    text: TextSpan(
                      children: [
                        const TextSpan(text: 'Swap ', style: TextStyle(color: Colors.blueGrey)),
                        TextSpan(
                          text: sub.original,
                          style: const TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold),
                        ),
                        const TextSpan(text: ' for ', style: TextStyle(color: Colors.blueGrey)),
                        TextSpan(
                          text: sub.substitute,
                          style: const TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    sub.reason,
                    style: TextStyle(color: Colors.blueGrey[300], fontSize: 13),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showRecentPlansSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1E293B),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 48,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.blueGrey[600],
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Load Recent Cooking Plan',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: ListView.builder(
                  itemCount: _recentPlans.length,
                  itemBuilder: (context, index) {
                    final plan = _recentPlans[index];
                    final dateStr = DateFormat('MMM dd, hh:mm a').format(plan.createdAt.toLocal());
                    return Card(
                      color: const Color(0xFF0F172A),
                      margin: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        title: Text(
                          plan.dayDescription,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(
                          '$dateStr | Budget: \$${plan.budgetLimit.toStringAsFixed(2)}',
                          style: TextStyle(color: Colors.blueGrey[400], fontSize: 12),
                        ),
                        trailing: const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.amber),
                        onTap: () {
                          _selectPlan(plan);
                          Navigator.of(context).pop();
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
