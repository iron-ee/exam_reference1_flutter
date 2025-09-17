// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'localized_language_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LocalizedLanguageModel {
  @JsonKey(name: 'ko')
  String? get ko;
  @JsonKey(name: 'en')
  String? get en;
  @JsonKey(name: 'vi')
  String? get vi;
  @JsonKey(name: 'id')
  String? get id;
  @JsonKey(name: 'ja')
  String? get ja;
  @JsonKey(name: 'zh-tw')
  String? get zhTw;
  @JsonKey(name: 'fr')
  String? get fr;

  /// Create a copy of LocalizedLanguageModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LocalizedLanguageModelCopyWith<LocalizedLanguageModel> get copyWith =>
      _$LocalizedLanguageModelCopyWithImpl<LocalizedLanguageModel>(
          this as LocalizedLanguageModel, _$identity);

  /// Serializes this LocalizedLanguageModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LocalizedLanguageModel &&
            (identical(other.ko, ko) || other.ko == ko) &&
            (identical(other.en, en) || other.en == en) &&
            (identical(other.vi, vi) || other.vi == vi) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.ja, ja) || other.ja == ja) &&
            (identical(other.zhTw, zhTw) || other.zhTw == zhTw) &&
            (identical(other.fr, fr) || other.fr == fr));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, ko, en, vi, id, ja, zhTw, fr);

  @override
  String toString() {
    return 'LocalizedLanguageModel(ko: $ko, en: $en, vi: $vi, id: $id, ja: $ja, zhTw: $zhTw, fr: $fr)';
  }
}

/// @nodoc
abstract mixin class $LocalizedLanguageModelCopyWith<$Res> {
  factory $LocalizedLanguageModelCopyWith(LocalizedLanguageModel value,
          $Res Function(LocalizedLanguageModel) _then) =
      _$LocalizedLanguageModelCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'ko') String? ko,
      @JsonKey(name: 'en') String? en,
      @JsonKey(name: 'vi') String? vi,
      @JsonKey(name: 'id') String? id,
      @JsonKey(name: 'ja') String? ja,
      @JsonKey(name: 'zh-tw') String? zhTw,
      @JsonKey(name: 'fr') String? fr});
}

/// @nodoc
class _$LocalizedLanguageModelCopyWithImpl<$Res>
    implements $LocalizedLanguageModelCopyWith<$Res> {
  _$LocalizedLanguageModelCopyWithImpl(this._self, this._then);

  final LocalizedLanguageModel _self;
  final $Res Function(LocalizedLanguageModel) _then;

  /// Create a copy of LocalizedLanguageModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ko = freezed,
    Object? en = freezed,
    Object? vi = freezed,
    Object? id = freezed,
    Object? ja = freezed,
    Object? zhTw = freezed,
    Object? fr = freezed,
  }) {
    return _then(_self.copyWith(
      ko: freezed == ko
          ? _self.ko
          : ko // ignore: cast_nullable_to_non_nullable
              as String?,
      en: freezed == en
          ? _self.en
          : en // ignore: cast_nullable_to_non_nullable
              as String?,
      vi: freezed == vi
          ? _self.vi
          : vi // ignore: cast_nullable_to_non_nullable
              as String?,
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      ja: freezed == ja
          ? _self.ja
          : ja // ignore: cast_nullable_to_non_nullable
              as String?,
      zhTw: freezed == zhTw
          ? _self.zhTw
          : zhTw // ignore: cast_nullable_to_non_nullable
              as String?,
      fr: freezed == fr
          ? _self.fr
          : fr // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _LocalizedLanguageModel implements LocalizedLanguageModel {
  const _LocalizedLanguageModel(
      {@JsonKey(name: 'ko') this.ko,
      @JsonKey(name: 'en') this.en,
      @JsonKey(name: 'vi') this.vi,
      @JsonKey(name: 'id') this.id,
      @JsonKey(name: 'ja') this.ja,
      @JsonKey(name: 'zh-tw') this.zhTw,
      @JsonKey(name: 'fr') this.fr});
  factory _LocalizedLanguageModel.fromJson(Map<String, dynamic> json) =>
      _$LocalizedLanguageModelFromJson(json);

  @override
  @JsonKey(name: 'ko')
  final String? ko;
  @override
  @JsonKey(name: 'en')
  final String? en;
  @override
  @JsonKey(name: 'vi')
  final String? vi;
  @override
  @JsonKey(name: 'id')
  final String? id;
  @override
  @JsonKey(name: 'ja')
  final String? ja;
  @override
  @JsonKey(name: 'zh-tw')
  final String? zhTw;
  @override
  @JsonKey(name: 'fr')
  final String? fr;

  /// Create a copy of LocalizedLanguageModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$LocalizedLanguageModelCopyWith<_LocalizedLanguageModel> get copyWith =>
      __$LocalizedLanguageModelCopyWithImpl<_LocalizedLanguageModel>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$LocalizedLanguageModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _LocalizedLanguageModel &&
            (identical(other.ko, ko) || other.ko == ko) &&
            (identical(other.en, en) || other.en == en) &&
            (identical(other.vi, vi) || other.vi == vi) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.ja, ja) || other.ja == ja) &&
            (identical(other.zhTw, zhTw) || other.zhTw == zhTw) &&
            (identical(other.fr, fr) || other.fr == fr));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, ko, en, vi, id, ja, zhTw, fr);

  @override
  String toString() {
    return 'LocalizedLanguageModel(ko: $ko, en: $en, vi: $vi, id: $id, ja: $ja, zhTw: $zhTw, fr: $fr)';
  }
}

/// @nodoc
abstract mixin class _$LocalizedLanguageModelCopyWith<$Res>
    implements $LocalizedLanguageModelCopyWith<$Res> {
  factory _$LocalizedLanguageModelCopyWith(_LocalizedLanguageModel value,
          $Res Function(_LocalizedLanguageModel) _then) =
      __$LocalizedLanguageModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'ko') String? ko,
      @JsonKey(name: 'en') String? en,
      @JsonKey(name: 'vi') String? vi,
      @JsonKey(name: 'id') String? id,
      @JsonKey(name: 'ja') String? ja,
      @JsonKey(name: 'zh-tw') String? zhTw,
      @JsonKey(name: 'fr') String? fr});
}

/// @nodoc
class __$LocalizedLanguageModelCopyWithImpl<$Res>
    implements _$LocalizedLanguageModelCopyWith<$Res> {
  __$LocalizedLanguageModelCopyWithImpl(this._self, this._then);

  final _LocalizedLanguageModel _self;
  final $Res Function(_LocalizedLanguageModel) _then;

  /// Create a copy of LocalizedLanguageModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? ko = freezed,
    Object? en = freezed,
    Object? vi = freezed,
    Object? id = freezed,
    Object? ja = freezed,
    Object? zhTw = freezed,
    Object? fr = freezed,
  }) {
    return _then(_LocalizedLanguageModel(
      ko: freezed == ko
          ? _self.ko
          : ko // ignore: cast_nullable_to_non_nullable
              as String?,
      en: freezed == en
          ? _self.en
          : en // ignore: cast_nullable_to_non_nullable
              as String?,
      vi: freezed == vi
          ? _self.vi
          : vi // ignore: cast_nullable_to_non_nullable
              as String?,
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      ja: freezed == ja
          ? _self.ja
          : ja // ignore: cast_nullable_to_non_nullable
              as String?,
      zhTw: freezed == zhTw
          ? _self.zhTw
          : zhTw // ignore: cast_nullable_to_non_nullable
              as String?,
      fr: freezed == fr
          ? _self.fr
          : fr // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
