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
import 'package:serverpod/serverpod.dart' as _is;

abstract class CommonlightException
    implements
        _is.SerializableException,
        _is.SerializableModel,
        _is.ProtocolSerialization {
  CommonlightException._({
    required this.code,
    required this.message,
  });

  factory CommonlightException({
    required String code,
    required String message,
  }) = _CommonlightExceptionImpl;

  factory CommonlightException.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CommonlightException(
      code: jsonSerialization['code'] as String,
      message: jsonSerialization['message'] as String,
    );
  }

  String code;

  String message;

  /// Returns a shallow copy of this [CommonlightException]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CommonlightException copyWith({
    String? code,
    String? message,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CommonlightException',
      'code': code,
      'message': message,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CommonlightException',
      'code': code,
      'message': message,
    };
  }

  @override
  String toString() {
    return 'CommonlightException(code: $code, message: $message)';
  }
}

class _CommonlightExceptionImpl extends CommonlightException {
  _CommonlightExceptionImpl({
    required String code,
    required String message,
  }) : super._(
         code: code,
         message: message,
       );

  /// Returns a shallow copy of this [CommonlightException]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CommonlightException copyWith({
    String? code,
    String? message,
  }) {
    return CommonlightException(
      code: code ?? this.code,
      message: message ?? this.message,
    );
  }
}
