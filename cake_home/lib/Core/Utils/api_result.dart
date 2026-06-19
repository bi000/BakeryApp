class ApiResult<T> {
  final T? data;
  final String? error;
  ApiResult._({this.data, this.error});

  // ✅ Success response
  factory ApiResult.success(T data) {
    return ApiResult._(data: data);
  }

  factory ApiResult.failure(String error) {
    return ApiResult._(error: error);
  }
  bool get isSuccess => error == null;
}
