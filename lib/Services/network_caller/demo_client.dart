import 'dart:convert';

import 'package:http/http.dart';
import 'package:http/testing.dart';

/// Turn this on with: flutter run --dart-define=DEMO_MODE=true
///
/// The app then answers its own login requests, so it works without the server.
const bool demoMode = bool.fromEnvironment('DEMO_MODE');
const String demoOtp = '123456';

final MockClient demoClient = MockClient((request) async {
  final path = request.url.pathSegments;
  if (path.contains('UserLogin')) return _success('Code sent');
  if (path.contains('VerifyLogin')) {
    return path.last == demoOtp
        ? _success('demo-token')
        : Response('Wrong code', 401);
  }
  if (path.contains('ReadProfile')) {
    return _success({'id': 1, 'cus_name': 'Demo User', 'user_id': 1});
  }
  if (path.contains('CreateProfile')) return _success(jsonDecode(request.body));
  return Response('Not found', 404);
});

Response _success(Object data) {
  return Response(jsonEncode({'msg': 'success', 'data': data}), 200);
}
