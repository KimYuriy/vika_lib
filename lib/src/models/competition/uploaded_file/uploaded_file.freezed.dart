// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'uploaded_file.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UploadedFileModel _$UploadedFileModelFromJson(Map<String, dynamic> json) {
  return _UploadedFileModel.fromJson(json);
}

/// @nodoc
mixin _$UploadedFileModel {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'stringifiedUint8ListFile')
  String get legacyContent => throw _privateConstructorUsedError;
  String get relativePath => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UploadedFileModelCopyWith<UploadedFileModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UploadedFileModelCopyWith<$Res> {
  factory $UploadedFileModelCopyWith(
          UploadedFileModel value, $Res Function(UploadedFileModel) then) =
      _$UploadedFileModelCopyWithImpl<$Res, UploadedFileModel>;
  @useResult
  $Res call(
      {int id,
      String name,
      @JsonKey(name: 'stringifiedUint8ListFile') String legacyContent,
      String relativePath});
}

/// @nodoc
class _$UploadedFileModelCopyWithImpl<$Res, $Val extends UploadedFileModel>
    implements $UploadedFileModelCopyWith<$Res> {
  _$UploadedFileModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? legacyContent = null,
    Object? relativePath = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      legacyContent: null == legacyContent
          ? _value.legacyContent
          : legacyContent // ignore: cast_nullable_to_non_nullable
              as String,
      relativePath: null == relativePath
          ? _value.relativePath
          : relativePath // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UploadedFileModelImplCopyWith<$Res>
    implements $UploadedFileModelCopyWith<$Res> {
  factory _$$UploadedFileModelImplCopyWith(_$UploadedFileModelImpl value,
          $Res Function(_$UploadedFileModelImpl) then) =
      __$$UploadedFileModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String name,
      @JsonKey(name: 'stringifiedUint8ListFile') String legacyContent,
      String relativePath});
}

/// @nodoc
class __$$UploadedFileModelImplCopyWithImpl<$Res>
    extends _$UploadedFileModelCopyWithImpl<$Res, _$UploadedFileModelImpl>
    implements _$$UploadedFileModelImplCopyWith<$Res> {
  __$$UploadedFileModelImplCopyWithImpl(_$UploadedFileModelImpl _value,
      $Res Function(_$UploadedFileModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? legacyContent = null,
    Object? relativePath = null,
  }) {
    return _then(_$UploadedFileModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      legacyContent: null == legacyContent
          ? _value.legacyContent
          : legacyContent // ignore: cast_nullable_to_non_nullable
              as String,
      relativePath: null == relativePath
          ? _value.relativePath
          : relativePath // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UploadedFileModelImpl implements _UploadedFileModel {
  const _$UploadedFileModelImpl(
      {required this.id,
      required this.name,
      @JsonKey(name: 'stringifiedUint8ListFile') this.legacyContent = '',
      this.relativePath = ''});

  factory _$UploadedFileModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$UploadedFileModelImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  @JsonKey(name: 'stringifiedUint8ListFile')
  final String legacyContent;
  @override
  @JsonKey()
  final String relativePath;

  @override
  String toString() {
    return 'UploadedFileModel(id: $id, name: $name, legacyContent: $legacyContent, relativePath: $relativePath)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UploadedFileModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.legacyContent, legacyContent) ||
                other.legacyContent == legacyContent) &&
            (identical(other.relativePath, relativePath) ||
                other.relativePath == relativePath));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, legacyContent, relativePath);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UploadedFileModelImplCopyWith<_$UploadedFileModelImpl> get copyWith =>
      __$$UploadedFileModelImplCopyWithImpl<_$UploadedFileModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UploadedFileModelImplToJson(
      this,
    );
  }
}

abstract class _UploadedFileModel implements UploadedFileModel {
  const factory _UploadedFileModel(
      {required final int id,
      required final String name,
      @JsonKey(name: 'stringifiedUint8ListFile') final String legacyContent,
      final String relativePath}) = _$UploadedFileModelImpl;

  factory _UploadedFileModel.fromJson(Map<String, dynamic> json) =
      _$UploadedFileModelImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  @JsonKey(name: 'stringifiedUint8ListFile')
  String get legacyContent;
  @override
  String get relativePath;
  @override
  @JsonKey(ignore: true)
  _$$UploadedFileModelImplCopyWith<_$UploadedFileModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
