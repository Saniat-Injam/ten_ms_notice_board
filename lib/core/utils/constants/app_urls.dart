class AppUrls {
  AppUrls._();

  static const String baseUrl = 'https://mock.tenms.local/api';
  static const String notices = '/notices';
  static String markNoticeRead(String id) => '/notices/$id/read';
  static String markNoticeUnread(String id) => '/notices/$id/unread';
  static const String markAllNoticesRead = '/notices/read-all';
}
