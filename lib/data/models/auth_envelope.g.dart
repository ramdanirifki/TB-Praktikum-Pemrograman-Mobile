// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_envelope.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AuthEnvelopeImpl _$$AuthEnvelopeImplFromJson(Map<String, dynamic> json) =>
    _$AuthEnvelopeImpl(
      data: AuthResult.fromJson(json['data'] as Map<String, dynamic>),
      message: json['message'] as String?,
    );

Map<String, dynamic> _$$AuthEnvelopeImplToJson(_$AuthEnvelopeImpl instance) =>
    <String, dynamic>{'data': instance.data, 'message': instance.message};

_$NullEnvelopeImpl _$$NullEnvelopeImplFromJson(Map<String, dynamic> json) =>
    _$NullEnvelopeImpl(message: json['message'] as String?);

Map<String, dynamic> _$$NullEnvelopeImplToJson(_$NullEnvelopeImpl instance) =>
    <String, dynamic>{'message': instance.message};
