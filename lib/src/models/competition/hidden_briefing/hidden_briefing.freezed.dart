// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'hidden_briefing.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

HiddenBriefingModel _$HiddenBriefingModelFromJson(Map<String, dynamic> json) {
  return _HiddenBriefingModel.fromJson(json);
}

/// @nodoc
mixin _$HiddenBriefingModel {
  @HiveField(0)
  String? get text => throw _privateConstructorUsedError;
  @HiveField(1)
  List<UploadedFileModel> get images => throw _privateConstructorUsedError;
  @HiveField(2)
  List<UploadedFileModel> get audios => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $HiddenBriefingModelCopyWith<HiddenBriefingModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HiddenBriefingModelCopyWith<$Res> {
  factory $HiddenBriefingModelCopyWith(
          HiddenBriefingModel value, $Res Function(HiddenBriefingModel) then) =
      _$HiddenBriefingModelCopyWithImpl<$Res, HiddenBriefingModel>;
  @useResult
  $Res call(
      {@HiveField(0) String? text,
      @HiveField(1) List<UploadedFileModel> images,
      @HiveField(2) List<UploadedFileModel> audios});
}

/// @nodoc
class _$HiddenBriefingModelCopyWithImpl<$Res, $Val extends HiddenBriefingModel>
    implements $HiddenBriefingModelCopyWith<$Res> {
  _$HiddenBriefingModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? text = freezed,
    Object? images = null,
    Object? audios = null,
  }) {
    return _then(_value.copyWith(
      text: freezed == text
          ? _value.text
          : text // ignore: cast_nullable_to_non_nullable
              as String?,
      images: null == images
          ? _value.images
          : images // ignore: cast_nullable_to_non_nullable
              as List<UploadedFileModel>,
      audios: null == audios
          ? _value.audios
          : audios // ignore: cast_nullable_to_non_nullable
              as List<UploadedFileModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$HiddenBriefingModelImplCopyWith<$Res>
    implements $HiddenBriefingModelCopyWith<$Res> {
  factory _$$HiddenBriefingModelImplCopyWith(_$HiddenBriefingModelImpl value,
          $Res Function(_$HiddenBriefingModelImpl) then) =
      __$$HiddenBriefingModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) String? text,
      @HiveField(1) List<UploadedFileModel> images,
      @HiveField(2) List<UploadedFileModel> audios});
}

/// @nodoc
class __$$HiddenBriefingModelImplCopyWithImpl<$Res>
    extends _$HiddenBriefingModelCopyWithImpl<$Res, _$HiddenBriefingModelImpl>
    implements _$$HiddenBriefingModelImplCopyWith<$Res> {
  __$$HiddenBriefingModelImplCopyWithImpl(_$HiddenBriefingModelImpl _value,
      $Res Function(_$HiddenBriefingModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? text = freezed,
    Object? images = null,
    Object? audios = null,
  }) {
    return _then(_$HiddenBriefingModelImpl(
      text: freezed == text
          ? _value.text
          : text // ignore: cast_nullable_to_non_nullable
              as String?,
      images: null == images
          ? _value._images
          : images // ignore: cast_nullable_to_non_nullable
              as List<UploadedFileModel>,
      audios: null == audios
          ? _value._audios
          : audios // ignore: cast_nullable_to_non_nullable
              as List<UploadedFileModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
@HiveType(typeId: 10, adapterName: 'HiddenBriefingModelAdapter')
class _$HiddenBriefingModelImpl extends _HiddenBriefingModel {
  const _$HiddenBriefingModelImpl(
      {@HiveField(0) this.text = null,
      @HiveField(1) final List<UploadedFileModel> images = const [],
      @HiveField(2) final List<UploadedFileModel> audios = const []})
      : _images = images,
        _audios = audios,
        super._();

  factory _$HiddenBriefingModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$HiddenBriefingModelImplFromJson(json);

  @override
  @JsonKey()
  @HiveField(0)
  final String? text;
  final List<UploadedFileModel> _images;
  @override
  @JsonKey()
  @HiveField(1)
  List<UploadedFileModel> get images {
    if (_images is EqualUnmodifiableListView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_images);
  }

  final List<UploadedFileModel> _audios;
  @override
  @JsonKey()
  @HiveField(2)
  List<UploadedFileModel> get audios {
    if (_audios is EqualUnmodifiableListView) return _audios;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_audios);
  }

  @override
  String toString() {
    return 'HiddenBriefingModel(text: $text, images: $images, audios: $audios)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HiddenBriefingModelImpl &&
            (identical(other.text, text) || other.text == text) &&
            const DeepCollectionEquality().equals(other._images, _images) &&
            const DeepCollectionEquality().equals(other._audios, _audios));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      text,
      const DeepCollectionEquality().hash(_images),
      const DeepCollectionEquality().hash(_audios));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$HiddenBriefingModelImplCopyWith<_$HiddenBriefingModelImpl> get copyWith =>
      __$$HiddenBriefingModelImplCopyWithImpl<_$HiddenBriefingModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HiddenBriefingModelImplToJson(
      this,
    );
  }
}

abstract class _HiddenBriefingModel extends HiddenBriefingModel {
  const factory _HiddenBriefingModel(
          {@HiveField(0) final String? text,
          @HiveField(1) final List<UploadedFileModel> images,
          @HiveField(2) final List<UploadedFileModel> audios}) =
      _$HiddenBriefingModelImpl;
  const _HiddenBriefingModel._() : super._();

  factory _HiddenBriefingModel.fromJson(Map<String, dynamic> json) =
      _$HiddenBriefingModelImpl.fromJson;

  @override
  @HiveField(0)
  String? get text;
  @override
  @HiveField(1)
  List<UploadedFileModel> get images;
  @override
  @HiveField(2)
  List<UploadedFileModel> get audios;
  @override
  @JsonKey(ignore: true)
  _$$HiddenBriefingModelImplCopyWith<_$HiddenBriefingModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
