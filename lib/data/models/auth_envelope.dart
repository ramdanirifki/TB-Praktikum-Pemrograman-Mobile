import 'package:freezed_annotation/freezed_annotation.dart';
import 'auth_result.dart';
part 'auth_envelope.freezed.dart';
part 'auth_envelope.g.dart';

@freezed
class AuthEnvelope with _$AuthEnvelope {
  const factory AuthEnvelope({
    required AuthResult data,
    String? message,
  }) = _AuthEnvelope;

  factory AuthEnvelope.fromJson(Map<String, dynamic> json) =>
      _$AuthEnvelopeFromJson(json);
}

@freezed
class NullEnvelope with _$NullEnvelope {
  const factory NullEnvelope({
    String? message,
  }) = _NullEnvelope;

  factory NullEnvelope.fromJson(Map<String, dynamic> json) =>
      _$NullEnvelopeFromJson(json);
}
