import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:reference1/feature/notice/data/model/localized_language_model.dart';

class NoticeDataSource {
  NoticeDataSource() {
    _initDio();
  }

  late final Dio _dio;
  final _baseUrl = 'url';

  void _initDio() {
    _dio = Dio(
      BaseOptions(
        baseUrl: _baseUrl,
        headers: {'Content-Type': 'application/json'},
      ),
    );
  }

  Future<LocalizedLanguageModel> getNotices() async {
    try {
      final response = await _dio.get('notices');
      return LocalizedLanguageModel.fromJson(response.data);
    } catch (e) {
      log('[getNotices] Error: $e');
      rethrow;
    }
  }

  Future<LocalizedLanguageModel> getNoticesDetails() async {
    try {
      final response = await _dio.get('notices/details');
      return LocalizedLanguageModel.fromJson(response.data);
    } catch (e) {
      log('[getNoticesDetails] Error: $e');
      rethrow;
    }
  }

  Future<void> getNoticeRead({required int noticeId}) async {
    try {
      await _dio.get('notices/$noticeId/read');
    } catch (e) {
      log('[getNoticeRead] Error: $e');
      rethrow;
    }
  }
}
