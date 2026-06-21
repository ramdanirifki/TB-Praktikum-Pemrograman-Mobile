// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_envelope.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AuthEnvelope _$AuthEnvelopeFromJson(Map<String, dynamic> json) {
  return _AuthEnvelope.fromJson(json);
}

/// @nodoc
mixin _$AuthEnvelope {
  AuthResult get data => throw _privateConstructorUsedError;
  String? get message => throw _privateConstructorUsedError;

  /// Serializes this AuthEnvelope to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AuthEnvelope
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AuthEnvelopeCopyWith<AuthEnvelope> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthEnvelopeCopyWith<$Res> {
  factory $AuthEnvelopeCopyWith(
    AuthEnvelope value,
    $Res Function(AuthEnvelope) then,
  ) = _$AuthEnvelopeCopyWithImpl<$Res, AuthEnvelope>;
  @useResult
  $Res call({AuthResult data, String? message});

  $AuthResultCopyWith<$Res> get data;
}

/// @nodoc
class _$AuthEnvelopeCopyWithImpl<$Res, $Val extends AuthEnvelope>
    implements $AuthEnvelopeCopyWith<$Res> {
  _$AuthEnvelopeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuthEnvelope
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? data = null, Object? message = freezed}) {
    return _then(
      _value.copyWith(
            data: null == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as AuthResult,
            message: freezed == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }

  /// Create a copy of AuthEnvelope
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AuthResultCopyWith<$Res> get data {
    return $AuthResultCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AuthEnvelopeImplCopyWith<$Res>
    implements $AuthEnvelopeCopyWith<$Res> {
  factory _$$AuthEnvelopeImplCopyWith(
    _$AuthEnvelopeImpl value,
    $Res Function(_$AuthEnvelopeImpl) then,
  ) = __$$AuthEnvelopeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({AuthResult data, String? message});

  @override
  $AuthResultCopyWith<$Res> get data;
}

/// @nodoc
class __$$AuthEnvelopeImplCopyWithImpl<$Res>
    extends _$AuthEnvelopeCopyWithImpl<$Res, _$AuthEnvelopeImpl>
    implements _$$AuthEnvelopeImplCopyWith<$Res> {
  __$$AuthEnvelopeImplCopyWithImpl(
    _$AuthEnvelopeImpl _value,
    $Res Function(_$AuthEnvelopeImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthEnvelope
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? data = null, Object? message = freezed}) {
    return _then(
      _$AuthEnvelopeImpl(
        data: null == data
            ? _value.data
            : data // ignore: cast_nullable_to_non_nullable
                  as AuthResult,
        message: freezed == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AuthEnvelopeImpl implements _AuthEnvelope {
  const _$AuthEnvelopeImpl({required this.data, this.message});

  factory _$AuthEnvelopeImpl.fromJson(Map<String, dynamic> json) =>
      _$$AuthEnvelopeImplFromJson(json);

  @override
  final AuthResult data;
  @override
  final String? message;

  @override
  String toString() {
    return 'AuthEnvelope(data: $data, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthEnvelopeImpl &&
            (identical(other.data, data) || other.data == data) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, data, message);

  /// Create a copy of AuthEnvelope
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AuthEnvelopeImplCopyWith<_$AuthEnvelopeImpl> get copyWith =>
      __$$AuthEnvelopeImplCopyWithImpl<_$AuthEnvelopeImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AuthEnvelopeImplToJson(this);
  }
}

abstract class _AuthEnvelope implements AuthEnvelope {
  const factory _AuthEnvelope({
    required final AuthResult data,
    final String? message,
  }) = _$AuthEnvelopeImpl;

  factory _AuthEnvelope.fromJson(Map<String, dynamic> json) =
      _$AuthEnvelopeImpl.fromJson;

  @override
  AuthResult get data;
  @override
  String? get message;

  /// Create a copy of AuthEnvelope
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AuthEnvelopeImplCopyWith<_$AuthEnvelopeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

NullEnvelope _$NullEnvelopeFromJson(Map<String, dynamic> json) {
  return _NullEnvelope.fromJson(json);
}

/// @nodoc
mixin _$NullEnvelope {
  String? get message => throw _privateConstructorUsedError;

  /// Serializes this NullEnvelope to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of NullEnvelope
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NullEnvelopeCopyWith<NullEnvelope> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NullEnvelopeCopyWith<$Res> {
  factory $NullEnvelopeCopyWith(
    NullEnvelope value,
    $Res Function(NullEnvelope) then,
  ) = _$NullEnvelopeCopyWithImpl<$Res, NullEnvelope>;
  @useResult
  $Res call({String? message});
}

/// @nodoc
class _$NullEnvelopeCopyWithImpl<$Res, $Val extends NullEnvelope>
    implements $NullEnvelopeCopyWith<$Res> {
  _$NullEnvelopeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NullEnvelope
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? message = freezed}) {
    return _then(
      _value.copyWith(
            message: freezed == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$NullEnvelopeImplCopyWith<$Res>
    implements $NullEnvelopeCopyWith<$Res> {
  factory _$$NullEnvelopeImplCopyWith(
    _$NullEnvelopeImpl value,
    $Res Function(_$NullEnvelopeImpl) then,
  ) = __$$NullEnvelopeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? message});
}

/// @nodoc
class __$$NullEnvelopeImplCopyWithImpl<$Res>
    extends _$NullEnvelopeCopyWithImpl<$Res, _$NullEnvelopeImpl>
    implements _$$NullEnvelopeImplCopyWith<$Res> {
  __$$NullEnvelopeImplCopyWithImpl(
    _$NullEnvelopeImpl _value,
    $Res Function(_$NullEnvelopeImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of NullEnvelope
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? message = freezed}) {
    return _then(
      _$NullEnvelopeImpl(
        message: freezed == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$NullEnvelopeImpl implements _NullEnvelope {
  const _$NullEnvelopeImpl({this.message});

  factory _$NullEnvelopeImpl.fromJson(Map<String, dynamic> json) =>
      _$$NullEnvelopeImplFromJson(json);

  @override
  final String? message;

  @override
  String toString() {
    return 'NullEnvelope(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NullEnvelopeImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, message);

  /// Create a copy of NullEnvelope
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NullEnvelopeImplCopyWith<_$NullEnvelopeImpl> get copyWith =>
      __$$NullEnvelopeImplCopyWithImpl<_$NullEnvelopeImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NullEnvelopeImplToJson(this);
  }
}

abstract class _NullEnvelope implements NullEnvelope {
  const factory _NullEnvelope({final String? message}) = _$NullEnvelopeImpl;

  factory _NullEnvelope.fromJson(Map<String, dynamic> json) =
      _$NullEnvelopeImpl.fromJson;

  @override
  String? get message;

  /// Create a copy of NullEnvelope
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NullEnvelopeImplCopyWith<_$NullEnvelopeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
