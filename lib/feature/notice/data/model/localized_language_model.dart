import 'package:freezed_annotation/freezed_annotation.dart';

part 'localized_language_model.freezed.dart';
part 'localized_language_model.g.dart';

@freezed
abstract class LocalizedLanguageModel with _$LocalizedLanguageModel {
  const factory LocalizedLanguageModel({
    String? ko,
    String? en,
    String? vi,
    String? id,
    String? ja,
    String? zhTw,
    String? fr,
  }) = _LocalizedLanguageModel;

  factory LocalizedLanguageModel.fromJson(Map<String, dynamic> json) =>
      _$LocalizedLanguageModelFromJson(json);
}
