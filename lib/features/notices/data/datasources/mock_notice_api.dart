import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:notice_board/features/notices/data/datasources/notice_local_storage.dart';
import 'package:notice_board/features/notices/data/models/notice_model.dart';

/// Simulated backend API powered by Dio + a mock Interceptor.
/// Keeps read flags in memory and initializes from local JSON + persisted overrides.
class MockNoticeApi {
  MockNoticeApi({
    required this._localStorage,
    AssetBundle? assetBundle,
    this.fetchDelay = const Duration(seconds: 5),
    this.mutationDelay = const Duration(milliseconds: 350),
  }) : _assetBundle = assetBundle ?? rootBundle {
    _dio = Dio(BaseOptions(baseUrl: 'https://mock.notice101.local'));
    _dio.interceptors.add(_MockNoticeInterceptor(this));
  }

  static const String _assetPath = 'assets/mock/notices.json';

  final NoticeLocalStorage _localStorage;
  final AssetBundle _assetBundle;
  final Duration fetchDelay;
  final Duration mutationDelay;

  late final Dio _dio;
  List<NoticeModel>? _memoryNotices;

  /// One-shot debug flag: causes the next GET /notices to fail once.
  bool failNextLoad = false;

  /// One-shot debug flag: causes the next POST save to fail once.
  bool failNextSave = false;

  /// Debug flag: returns an empty notice list when enabled.
  bool simulateEmpty = false;

  Future<List<NoticeModel>> getNotices({bool unreadOnly = false}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/notices',
      queryParameters: unreadOnly ? {'filter': 'unread'} : null,
    );
    final rawList = response.data?['notices'] as List<dynamic>? ?? [];
    return rawList
        .map((item) => NoticeModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<void> markAsRead(String id) async {
    await _dio.post<Map<String, dynamic>>('/notices/$id/read');
  }

  Future<void> markAsUnread(String id) async {
    await _dio.post<Map<String, dynamic>>('/notices/$id/unread');
  }

  Future<int> markAllAsRead() async {
    final response = await _dio.post<Map<String, dynamic>>('/notices/read-all');
    return response.data?['updated'] as int? ?? 0;
  }

  List<String> get loadedNoticeIds =>
      _memoryNotices?.map((n) => n.id).toList() ?? const [];

  Future<void> resetInMemoryState() async {
    _memoryNotices = null;
    await _ensureLoaded(applyLocalOverrides: false);
  }

  Future<List<NoticeModel>> _ensureLoaded({
    bool applyLocalOverrides = true,
  }) async {
    if (_memoryNotices != null) return _memoryNotices!;

    final rawJson = await _assetBundle.loadString(_assetPath);
    final decoded = jsonDecode(rawJson) as Map<String, dynamic>;
    final list = decoded['notices'] as List<dynamic>? ?? [];
    final overrides = applyLocalOverrides
        ? _localStorage.loadReadOverrides()
        : <String, bool>{};

    _memoryNotices = list.map((item) {
      final model = NoticeModel.fromJson(item as Map<String, dynamic>);
      final override = overrides[model.id];
      return override != null ? model.copyWith(isRead: override) : model;
    }).toList();

    return _memoryNotices!;
  }
}

class _MockNoticeInterceptor extends Interceptor {
  _MockNoticeInterceptor(this._api);

  final MockNoticeApi _api;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final path = options.path;
    final method = options.method.toUpperCase();

    if (method == 'GET' && path == '/notices') {
      await Future<void>.delayed(_api.fetchDelay);

      if (_api.failNextLoad) {
        _api.failNextLoad = false;
        handler.reject(
          DioException(
            requestOptions: options,
            type: DioExceptionType.connectionError,
            message: 'Simulated network failure',
          ),
        );
        return;
      }

      if (_api.simulateEmpty) {
        handler.resolve(
          Response<Map<String, dynamic>>(
            requestOptions: options,
            statusCode: 200,
            data: {
              'server_time': DateTime.now().toIso8601String(),
              'notices': <Map<String, dynamic>>[],
            },
          ),
        );
        return;
      }

      final notices = await _api._ensureLoaded();
      final unreadOnly = options.queryParameters['filter'] == 'unread';
      final filtered = unreadOnly
          ? notices.where((n) => !n.isRead).toList()
          : notices;

      handler.resolve(
        Response<Map<String, dynamic>>(
          requestOptions: options,
          statusCode: 200,
          data: {
            'server_time': DateTime.now().toIso8601String(),
            'notices': filtered.map((n) => n.toJson()).toList(),
          },
        ),
      );
      return;
    }

    if (method == 'POST' && path == '/notices/read-all') {
      await Future<void>.delayed(_api.mutationDelay);

      if (_api.failNextSave) {
        _api.failNextSave = false;
        handler.reject(
          DioException(
            requestOptions: options,
            type: DioExceptionType.badResponse,
            message: 'Simulated save failure',
          ),
        );
        return;
      }

      final notices = await _api._ensureLoaded();
      var updatedCount = 0;
      _api._memoryNotices = notices.map((n) {
        if (!n.isRead) {
          updatedCount++;
          return n.copyWith(isRead: true);
        }
        return n;
      }).toList();

      handler.resolve(
        Response<Map<String, dynamic>>(
          requestOptions: options,
          statusCode: 200,
          data: {'updated': updatedCount},
        ),
      );
      return;
    }

    final singleMatch = RegExp(
      r'^/notices/([^/]+)/(read|unread)$',
    ).firstMatch(path);
    if (method == 'POST' && singleMatch != null) {
      await Future<void>.delayed(_api.mutationDelay);

      if (_api.failNextSave) {
        _api.failNextSave = false;
        handler.reject(
          DioException(
            requestOptions: options,
            type: DioExceptionType.badResponse,
            message: 'Simulated save failure',
          ),
        );
        return;
      }

      final id = singleMatch.group(1)!;
      final markRead = singleMatch.group(2) == 'read';
      final notices = await _api._ensureLoaded();

      _api._memoryNotices = notices
          .map((n) => n.id == id ? n.copyWith(isRead: markRead) : n)
          .toList();

      handler.resolve(
        Response<Map<String, dynamic>>(
          requestOptions: options,
          statusCode: 200,
          data: {'id': id, 'is_read': markRead},
        ),
      );
      return;
    }

    handler.next(options);
  }
}
