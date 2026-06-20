import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

class CookingPlanEndpoint extends Endpoint {
  
  Future<CookingPlan> generateCookingPlan(Session session, String dayDescription, double budgetLimit) async {
    final apiKey = Platform.environment['GEMINI_API_KEY'] ?? '';
    
    Map<String, dynamic>? jsonPlan;
    
    if (apiKey.isNotEmpty) {
      try {
        jsonPlan = await _generateWithGemini(apiKey, dayDescription, budgetLimit);
      } catch (e) {
        session.log('Gemini generation failed, falling back to mock: $e', level: LogLevel.warning);
      }
    }
    
    if (jsonPlan == null) {
      jsonPlan = _generateMockPlan(dayDescription, budgetLimit);
    }
    
    // Calculate total cost and budget status
    final List<dynamic> groceryJson = jsonPlan['groceryList'] ?? [];
    double totalCost = 0.0;
    final List<GroceryItem> groceryList = [];
    
    for (var item in groceryJson) {
      final name = item['name'] as String? ?? 'Unknown Item';
      final cost = (item['estimatedCost'] as num?)?.toDouble() ?? 1.5;
      totalCost += cost;
      groceryList.add(GroceryItem(
        name: name,
        estimatedCost: cost,
        isBought: false,
      ));
    }
    
    // Round to 2 decimal places
    totalCost = double.parse(totalCost.toStringAsFixed(2));
    
    final bool isBudgetFeasible = totalCost <= budgetLimit;
    String budgetStatus = 'feasible';
    if (totalCost > budgetLimit) {
      budgetStatus = 'over_budget';
    } else if (totalCost > budgetLimit * 0.85) {
      budgetStatus = 'tight';
    } else {
      budgetStatus = 'under_budget';
    }
    
    final breakfastJson = jsonPlan['breakfast'] ?? {};
    final lunchJson = jsonPlan['lunch'] ?? {};
    final dinnerJson = jsonPlan['dinner'] ?? {};
    
    final breakfast = Meal(
      name: breakfastJson['name'] as String? ?? 'Breakfast Scramble',
      type: 'Breakfast',
      prepTime: breakfastJson['prepTime'] as String? ?? '10 mins',
      instructions: List<String>.from(breakfastJson['instructions'] ?? ['Cook eggs', 'Toast bread']),
      ingredients: List<String>.from(breakfastJson['ingredients'] ?? ['Eggs', 'Bread', 'Butter']),
    );
    
    final lunch = Meal(
      name: lunchJson['name'] as String? ?? 'Fresh Garden Wrap',
      type: 'Lunch',
      prepTime: lunchJson['prepTime'] as String? ?? '15 mins',
      instructions: List<String>.from(lunchJson['instructions'] ?? ['Assemble wrap', 'Serve cold']),
      ingredients: List<String>.from(lunchJson['ingredients'] ?? ['Tortilla', 'Lettuce', 'Tomato', 'Hummus']),
    );
    
    final dinner = Meal(
      name: dinnerJson['name'] as String? ?? 'One-pot Garlic Pasta',
      type: 'Dinner',
      prepTime: dinnerJson['prepTime'] as String? ?? '20 mins',
      instructions: List<String>.from(dinnerJson['instructions'] ?? ['Boil pasta', 'Sauté garlic', 'Mix together']),
      ingredients: List<String>.from(dinnerJson['ingredients'] ?? ['Pasta', 'Garlic', 'Olive Oil', 'Parmesan']),
    );
    
    final List<dynamic> substitutionsJson = jsonPlan['substitutions'] ?? [];
    final List<Substitution> substitutions = [];
    for (var item in substitutionsJson) {
      substitutions.add(Substitution(
        original: item['original'] as String? ?? '',
        substitute: item['substitute'] as String? ?? '',
        reason: item['reason'] as String? ?? '',
      ));
    }
    
    final plan = CookingPlan(
      dayDescription: dayDescription,
      budgetLimit: budgetLimit,
      estimatedTotalCost: totalCost,
      isBudgetFeasible: isBudgetFeasible,
      budgetStatus: budgetStatus,
      breakfast: breakfast,
      lunch: lunch,
      dinner: dinner,
      groceryList: groceryList,
      substitutions: substitutions,
      createdAt: DateTime.now(),
    );
    
    return await CookingPlan.db.insertRow(session, plan);
  }
  
  Future<CookingPlan?> saveCookingPlan(Session session, CookingPlan plan) async {
    return await CookingPlan.db.updateRow(session, plan);
  }
  
  Future<CookingPlan?> toggleGroceryItem(Session session, int planId, String itemName, bool isBought) async {
    final plan = await CookingPlan.db.findById(session, planId);
    if (plan == null) return null;
    
    final updatedList = plan.groceryList.map((item) {
      if (item.name == itemName) {
        return GroceryItem(
          name: item.name,
          estimatedCost: item.estimatedCost,
          isBought: isBought,
        );
      }
      return item;
    }).toList();
    
    plan.groceryList = updatedList;
    return await CookingPlan.db.updateRow(session, plan);
  }
  
  Future<List<CookingPlan>> getRecentPlans(Session session) async {
    return await CookingPlan.db.find(
      session,
      orderBy: (p) => p.createdAt,
      orderDescending: true,
      limit: 10,
    );
  }
  
  // Gemini API helper
  Future<Map<String, dynamic>> _generateWithGemini(String apiKey, String dayDescription, double budgetLimit) async {
    final client = HttpClient();
    final uri = Uri.parse('https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent?key=$apiKey');
    
    final prompt = '''
Generate a structured meal planning flow for a user's day.
Day Description: "$dayDescription"
Budget Limit: \$$budgetLimit

Produce a JSON response matching the following schema. All fields are required:
{
  "breakfast": {
    "name": "string",
    "prepTime": "string",
    "instructions": ["string"],
    "ingredients": ["string"]
  },
  "lunch": {
    "name": "string",
    "prepTime": "string",
    "instructions": ["string"],
    "ingredients": ["string"]
  },
  "dinner": {
    "name": "string",
    "prepTime": "string",
    "instructions": ["string"],
    "ingredients": ["string"]
  },
  "groceryList": [
    {
      "name": "string",
      "estimatedCost": number
    }
  ],
  "substitutions": [
    {
      "original": "string",
      "substitute": "string",
      "reason": "string"
    }
  ]
}

Ensure the food selections match the day's vibe (e.g. quick meals if busy, comforting if tired, cheap if low budget).
Keep the grocery list complete with realistic prices so we can compute budget feasibility.
Provide 2-3 substitution options for expensive or hard-to-find ingredients to help stay under budget.
''';

    final requestBody = {
      'contents': [
        {
          'parts': [{'text': prompt}]
        }
      ],
      'generationConfig': {
        'responseMimeType': 'application/json',
      }
    };
    
    final request = await client.postUrl(uri);
    request.headers.contentType = ContentType.json;
    request.write(jsonEncode(requestBody));
    
    final response = await request.close();
    final responseBody = await response.transform(utf8.decoder).join();
    client.close();
    
    if (response.statusCode != 200) {
      throw HttpException('Gemini API returned status code ${response.statusCode}: $responseBody');
    }
    
    final parsed = jsonDecode(responseBody);
    final text = parsed['candidates'][0]['content']['parts'][0]['text'] as String;
    return jsonDecode(text.trim()) as Map<String, dynamic>;
  }
  
  // High quality Mock fallback
  Map<String, dynamic> _generateMockPlan(String dayDescription, double budgetLimit) {
    final desc = dayDescription.toLowerCase();
    
    final bool isBusy = desc.contains('busy') || desc.contains('work') || desc.contains('fast') || desc.contains('time') || desc.contains('hurry') || desc.contains('late');
    final bool isHealthy = desc.contains('health') || desc.contains('diet') || desc.contains('fit') || desc.contains('clean') || desc.contains('green') || desc.contains('veg');
    final bool isLowBudget = budgetLimit < 15.0;
    
    if (isLowBudget) {
      return {
        'breakfast': {
          'name': 'Budget Oats with Banana',
          'prepTime': '5 mins',
          'instructions': ['Boil oats in water or milk', 'Slice banana on top', 'Drizzle with honey'],
          'ingredients': ['Oats', 'Banana', 'Milk', 'Honey'],
        },
        'lunch': {
          'name': 'Simple Rice and Beans',
          'prepTime': '15 mins',
          'instructions': ['Heat canned black beans with cumin', 'Serve over cooked white rice', 'Top with chopped cilantro'],
          'ingredients': ['White Rice', 'Black Beans', 'Cumin', 'Cilantro'],
        },
        'dinner': {
          'name': 'Hearty Lentil Soup',
          'prepTime': '25 mins',
          'instructions': ['Sauté onions and carrots', 'Add dry lentils, vegetable broth, and spices', 'Simmer until tender'],
          'ingredients': ['Onions', 'Carrots', 'Lentils', 'Vegetable Broth'],
        },
        'groceryList': [
          {'name': 'Oats (1 bag)', 'estimatedCost': 2.0},
          {'name': 'Bananas (bundle)', 'estimatedCost': 1.2},
          {'name': 'White Rice (1 bag)', 'estimatedCost': 1.5},
          {'name': 'Canned Black Beans (2 cans)', 'estimatedCost': 1.8},
          {'name': 'Lentils (1 bag)', 'estimatedCost': 1.5},
          {'name': 'Carrots & Onions', 'estimatedCost': 2.0},
          {'name': 'Vegetable Broth', 'estimatedCost': 1.5},
        ],
        'substitutions': [
          {'original': 'Vegetable Broth', 'substitute': 'Water + Bouillon Cube', 'reason': 'Reduces cost by 50%'},
          {'original': 'Milk', 'substitute': 'Water', 'reason': 'Cheaper base for oats'}
        ]
      };
    }
    
    if (isBusy) {
      return {
        'breakfast': {
          'name': '3-Minute Peanut Butter Toast',
          'prepTime': '3 mins',
          'instructions': ['Toast slices of whole wheat bread', 'Spread creamy peanut butter', 'Add sliced banana'],
          'ingredients': ['Whole Wheat Bread', 'Peanut Butter', 'Banana'],
        },
        'lunch': {
          'name': 'Quick Turkey & Cheese Wrap',
          'prepTime': '5 mins',
          'instructions': ['Lay out tortilla wrap', 'Layer turkey breast, cheese, and spinach', 'Roll up tightly and cut'],
          'ingredients': ['Tortilla Wraps', 'Sliced Turkey Breast', 'Swiss Cheese', 'Baby Spinach'],
        },
        'dinner': {
          'name': '15-Minute Tomato & Garlic Pasta',
          'prepTime': '15 mins',
          'instructions': ['Boil spaghetti', 'Sauté cherry tomatoes and garlic in olive oil', 'Toss pasta with tomatoes and top with parmesan'],
          'ingredients': ['Spaghetti', 'Cherry Tomatoes', 'Garlic', 'Olive Oil', 'Parmesan Cheese'],
        },
        'groceryList': [
          {'name': 'Whole Wheat Bread', 'estimatedCost': 2.5},
          {'name': 'Peanut Butter', 'estimatedCost': 3.0},
          {'name': 'Bananas', 'estimatedCost': 1.2},
          {'name': 'Tortilla Wraps', 'estimatedCost': 2.0},
          {'name': 'Sliced Turkey Breast', 'estimatedCost': 4.5},
          {'name': 'Swiss Cheese', 'estimatedCost': 3.0},
          {'name': 'Spaghetti', 'estimatedCost': 1.5},
          {'name': 'Cherry Tomatoes', 'estimatedCost': 2.5},
          {'name': 'Parmesan Cheese', 'estimatedCost': 3.5},
        ],
        'substitutions': [
          {'original': 'Sliced Turkey Breast', 'substitute': 'Canned Chickpeas', 'reason': 'Saves time and is cheaper'},
          {'original': 'Swiss Cheese', 'substitute': 'Cheddar Cheese', 'reason': 'Commonly available and cheaper'}
        ]
      };
    }
    
    if (isHealthy) {
      return {
        'breakfast': {
          'name': 'Avocado Egg White Scramble',
          'prepTime': '8 mins',
          'instructions': ['Whisk egg whites with spinach', 'Scramble in a pan with olive oil', 'Serve with fresh sliced avocado'],
          'ingredients': ['Egg Whites', 'Spinach', 'Avocado', 'Olive Oil'],
        },
        'lunch': {
          'name': 'Quinoa Garden Salad',
          'prepTime': '15 mins',
          'instructions': ['Rinse and boil quinoa', 'Chop cucumber, tomatoes, and parsley', 'Toss with olive oil and lemon juice'],
          'ingredients': ['Quinoa', 'Cucumber', 'Cherry Tomatoes', 'Parsley', 'Lemon'],
        },
        'dinner': {
          'name': 'Lemon Herb Baked Salmon',
          'prepTime': '20 mins',
          'instructions': ['Preheat oven to 400°F', 'Season salmon with herbs, salt, and lemon slices', 'Bake for 12-15 mins with broccoli'],
          'ingredients': ['Salmon Fillets', 'Broccoli', 'Lemon', 'Dried Herbs'],
        },
        'groceryList': [
          {'name': 'Egg Whites Carton', 'estimatedCost': 3.5},
          {'name': 'Baby Spinach', 'estimatedCost': 2.5},
          {'name': 'Avocados (2)', 'estimatedCost': 3.0},
          {'name': 'Quinoa (1 bag)', 'estimatedCost': 4.0},
          {'name': 'Cucumber & Lemon', 'estimatedCost': 2.0},
          {'name': 'Salmon Fillets (2)', 'estimatedCost': 12.0},
          {'name': 'Broccoli Crown', 'estimatedCost': 2.0},
        ],
        'substitutions': [
          {'original': 'Salmon Fillets', 'substitute': 'Tofu Blocks or Chicken Breast', 'reason': 'Reduces the plan cost significantly'},
          {'original': 'Quinoa', 'substitute': 'Brown Rice', 'reason': 'Lower cost fiber option'}
        ]
      };
    }
    
    // Default balanced/premium plan
    return {
      'breakfast': {
        'name': 'Fluffy Blueberry Pancakes',
        'prepTime': '15 mins',
        'instructions': ['Mix pancake batter', 'Fold in fresh blueberries', 'Cook on a hot griddle until bubbly', 'Serve with maple syrup'],
        'ingredients': ['Pancake Mix', 'Blueberries', 'Maple Syrup', 'Butter'],
      },
      'lunch': {
        'name': 'Chicken Caesar Salad Wrap',
        'prepTime': '10 mins',
        'instructions': ['Warm the tortilla', 'Toss grilled chicken, romaine, and Caesar dressing', 'Wrap tightly and slice'],
        'ingredients': ['Tortilla Wraps', 'Grilled Chicken Strips', 'Romaine Lettuce', 'Caesar Dressing'],
      },
      'dinner': {
        'name': 'Creamy Mushroom Risotto',
        'prepTime': '30 mins',
        'instructions': ['Sauté mushrooms and garlic', 'Toast arborio rice', 'Slowly add warm vegetable broth while stirring', 'Finish with parmesan and butter'],
        'ingredients': ['Arborio Rice', 'Mushrooms', 'Garlic', 'Vegetable Broth', 'Parmesan Cheese'],
      },
      'groceryList': [
        {'name': 'Pancake Mix & Syrup', 'estimatedCost': 4.5},
        {'name': 'Fresh Blueberries', 'estimatedCost': 3.0},
        {'name': 'Tortilla Wraps', 'estimatedCost': 2.0},
        {'name': 'Grilled Chicken Strips', 'estimatedCost': 5.5},
        {'name': 'Romaine & Caesar Dressing', 'estimatedCost': 3.5},
        {'name': 'Arborio Rice', 'estimatedCost': 3.0},
        {'name': 'Fresh Mushrooms', 'estimatedCost': 2.5},
        {'name': 'Parmesan Cheese', 'estimatedCost': 3.5},
      ],
      'substitutions': [
        {'original': 'Arborio Rice', 'substitute': 'Jasmine Rice', 'reason': 'Easier to find and cheaper'},
        {'original': 'Grilled Chicken Strips', 'substitute': 'Canned Tuna or Chickpeas', 'reason': 'More affordable and shelf-stable'}
      ]
    };
  }
}
