import '../../../../core/services/api_services/network_caller.dart';
import '../../../../core/services/api_services/notice_mock_adapter.dart';
import '../../../../core/utils/constants/app_urls.dart';
import '../models/notice_model.dart';

class NoticeRepository {
  NoticeRepository({NetworkCaller? networkCaller})
    : _networkCaller =
          networkCaller ??
          NetworkCaller(
            baseUrl: AppUrls.baseUrl,
            httpClientAdapter: NoticeMockAdapter(),
          );

  final NetworkCaller _networkCaller;

  Future<List<NoticeModel>> fetchNotices() async {
    final response = await _networkCaller.getRequest(
      AppUrls.notices,
      requiresAuth: false,
    );
    if (!response.isSuccess) {
      throw Exception(
        response.errorMessage.isNotEmpty
            ? response.errorMessage
            : "Couldn't load notices",
      );
    }

    return _parseNoticeList(response.responseData);
  }

  Future<List<NoticeModel>> fetchUnreadNotices() async {
    final response = await _networkCaller.getRequest(
      AppUrls.notices,
      queryParameters: const {'filter': 'unread'},
      requiresAuth: false,
    );
    if (!response.isSuccess) {
      throw Exception(
        response.errorMessage.isNotEmpty
            ? response.errorMessage
            : "Couldn't load unread notices",
      );
    }

    return _parseNoticeList(response.responseData);
  }

  List<NoticeModel> _parseNoticeList(dynamic data) {
    if (data is! Map<String, dynamic>) {
      throw Exception('Invalid response format');
    }
    final rawList = data['notices'];
    if (rawList is! List) {
      throw Exception('Missing notices list in response');
    }

    return rawList
        .whereType<Map<String, dynamic>>()
        .map(NoticeModel.fromJson)
        .toList();
  }

  Future<void> markAsRead(String noticeId) async {
    final response = await _networkCaller.postRequest(
      AppUrls.markNoticeRead(noticeId),
      requiresAuth: false,
    );
    if (!response.isSuccess) {
      throw Exception(
        response.errorMessage.isNotEmpty
            ? response.errorMessage
            : "Couldn't mark as read",
      );
    }
  }

  Future<void> markAsUnread(String noticeId) async {
    final response = await _networkCaller.postRequest(
      AppUrls.markNoticeUnread(noticeId),
      requiresAuth: false,
    );
    if (!response.isSuccess) {
      throw Exception(
        response.errorMessage.isNotEmpty
            ? response.errorMessage
            : "Couldn't mark as unread",
      );
    }
  }

  Future<void> markAllAsRead(List<String> noticeIds) async {
    final response = await _networkCaller.postRequest(
      AppUrls.markAllNoticesRead,
      requiresAuth: false,
    );
    if (!response.isSuccess) {
      throw Exception(
        response.errorMessage.isNotEmpty
            ? response.errorMessage
            : "Couldn't mark all as read",
      );
    }
  }
}
