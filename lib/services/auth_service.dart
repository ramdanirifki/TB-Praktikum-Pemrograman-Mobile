import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../data/models/auth_envelope.dart';
import '../data/models/auth_request.dart';

part 'auth_service.g.dart';

@RestApi()
abstract class AuthService {
  factory AuthService(Dio dio, {String baseUrl}) = _AuthService;

  @POST('/api/v1/auth/register')
  Future<AuthEnvelope> register(@Body() RegisterRequest body);

  @POST('/api/v1/auth/login')
  Future<AuthEnvelope> login(@Body() LoginRequest body);

  @POST('/api/v1/auth/logout')
  Future<NullEnvelope> logout();
}
