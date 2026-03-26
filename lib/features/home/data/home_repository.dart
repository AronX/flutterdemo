import '../models/remote_profile.dart';
import '../../../core/network/dio_client.dart';

class HomeRepository {
  HomeRepository(this._dioClient);

  final DioClient _dioClient;

  Future<RemoteProfile> fetchProfile() async {
    final response = await _dioClient.dio.get<Map<String, dynamic>>('/users/1');
    return RemoteProfile.fromJson(response.data!);
  }
}
