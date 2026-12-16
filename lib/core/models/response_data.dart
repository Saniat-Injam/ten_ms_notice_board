class ResponseData {
  final bool isSuccess;
  final int statusCode;
  final String errorMessage;
  final dynamic responseData;

  const ResponseData({
    required this.isSuccess,
    required this.statusCode,
    required this.errorMessage,
    required this.responseData,
  });

  factory ResponseData.success({
    required int statusCode,
    dynamic data,
  }) {
    return ResponseData(
      isSuccess: true,
      statusCode: statusCode,
      errorMessage: '',
      responseData: data,
    );
  }

  factory ResponseData.failure({
    required int statusCode,
    required String errorMessage,
    dynamic data,
  }) {
    return ResponseData(
      isSuccess: false,
      statusCode: statusCode,
      errorMessage: errorMessage,
      responseData: data,
    );
  }

  bool get isCancelled => !isSuccess && statusCode == 499;
}
