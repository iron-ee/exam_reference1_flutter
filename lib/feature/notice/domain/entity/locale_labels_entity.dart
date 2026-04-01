import 'package:equatable/equatable.dart';
import 'package:reference1/feature/notice/data/model/localized_language_model.dart';

class LocaleLabelsEntity with EquatableMixin {
  final String? ko;
  final String? en;
  final String? vi;
  final String? id;
  final String? ja;
  final String? zhTw;
  final String? fr;

  LocaleLabelsEntity({
    this.ko,
    this.en,
    this.vi,
    this.id,
    this.ja,
    this.zhTw,
    this.fr,
  });

  @override
  List<Object?> get props => [ko, en, vi, id, ja, zhTw, fr];

  LocaleLabelsEntity copyWith({
    String? ko,
    String? en,
    String? vi,
    String? id,
    String? ja,
    String? zhTw,
    String? fr,
  }) {
    return LocaleLabelsEntity(
      ko: ko ?? this.ko,
      en: en ?? this.en,
      vi: vi ?? this.vi,
      id: id ?? this.id,
      ja: ja ?? this.ja,
      zhTw: zhTw ?? this.zhTw,
      fr: fr ?? this.fr,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ko': ko,
      'en': en,
      'vi': vi,
      'id': id,
      'ja': ja,
      'zh-tw': zhTw,
      'fr': fr,
    };
  }

  factory LocaleLabelsEntity.fromJson(Map<String, dynamic> json) {
    return LocaleLabelsEntity(
      ko: json['ko'] as String?,
      en: json['en'] as String?,
      vi: json['vi'] as String?,
      id: json['id'] as String?,
      ja: json['ja'] as String?,
      zhTw: json['zh-tw'] as String?,
      fr: json['fr'] as String?,
    );
  }
}

/// Mapper
extension LocalizedLanguageMapper on LocalizedLanguageModel {
  LocaleLabelsEntity toEntity() {
    return LocaleLabelsEntity(
      ko: ko,
      en: en,
      vi: vi,
      id: id,
      ja: ja,
      zhTw: zhTw,
      fr: fr,
    );
  }
}
