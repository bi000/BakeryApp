// implementating auth Interceptor(),
//An interceptor is like checkpoint in your network pipline. It lets you to see,modify or react to
//every request and response before your app actually use them.
//Dio interceptor sits between server and App(),
//Dio provides 3 hooks. OnRequest(),OnResponse() and onError()
/* 1) On reqeust() is used for:
- modifying headers,
-adding auth token automatically
- login request
2) OnResponse() used for:
- data fromatting 
- Global success Handling()
*/
import 'package:cake_home/Core/Storage/secure_token_storage.dart';
import 'package:dio/dio.dart';

// this handles token base request without manually modifying the header
class AuthInterceptor extends Interceptor {
  final TokenStorage storage;
  AuthInterceptor({required this.storage});
  @override
  void onRequest(options, handler) async {
    final path = options.path; // getting path

    // 🚫 never attach token for auth endpoints
    if (path.contains('/login/') || path.contains('/token/refresh/')) {
      return handler.next(options);
    }
    final token = await storage.getAccessToken();
    print('saved token is:$token');

    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    handler.next(options);
  }

  //handling error on exception
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    //refreshing access token if it expires
    if (err.response?.statusCode == 401) {
      final refresh = await storage.getRefreshToken();
      if (refresh != null) {
        final response = await Dio().post(
          'token/refresh/',
          data: {'refresh': refresh},
        );
        final newAccess = response.data['access'];
        //storing new access token in old one is invalid
        await storage.saveToken(newAccess, refresh);
        //assign new access token if old one is invalid
        err.requestOptions.headers['Authorization'] = 'Bearer $newAccess';
        final clone = await Dio().fetch(err.requestOptions);
        return handler.resolve(clone);
      }
    }
  }
}
