/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/serverpod.dart' as _i1;

abstract class Substitution
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  Substitution._({
    required this.original,
    required this.substitute,
    required this.reason,
  });

  factory Substitution({
    required String original,
    required String substitute,
    required String reason,
  }) = _SubstitutionImpl;

  factory Substitution.fromJson(Map<String, dynamic> jsonSerialization) {
    return Substitution(
      original: jsonSerialization['original'] as String,
      substitute: jsonSerialization['substitute'] as String,
      reason: jsonSerialization['reason'] as String,
    );
  }

  String original;

  String substitute;

  String reason;

  /// Returns a shallow copy of this [Substitution]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Substitution copyWith({
    String? original,
    String? substitute,
    String? reason,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Substitution',
      'original': original,
      'substitute': substitute,
      'reason': reason,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Substitution',
      'original': original,
      'substitute': substitute,
      'reason': reason,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _SubstitutionImpl extends Substitution {
  _SubstitutionImpl({
    required String original,
    required String substitute,
    required String reason,
  }) : super._(
         original: original,
         substitute: substitute,
         reason: reason,
       );

  /// Returns a shallow copy of this [Substitution]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Substitution copyWith({
    String? original,
    String? substitute,
    String? reason,
  }) {
    return Substitution(
      original: original ?? this.original,
      substitute: substitute ?? this.substitute,
      reason: reason ?? this.reason,
    );
  }
}
