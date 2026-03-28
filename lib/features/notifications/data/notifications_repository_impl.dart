import '../../../core/network/api_client.dart';
import '../../../shared/models/notification_model.dart';
import '../domain/notifications_repository.dart';

class NotificationsRepositoryImpl implements NotificationsRepository {
  NotificationsRepositoryImpl(this._apiClient);

  final ApiClient _apiClient;

  @override
  Future<List<NotificationModel>> fetchNotifications() async {
    final response = await _apiClient.get('/notifications');
    final rows = response.data['data'] as List<dynamic>? ?? [];
    return rows.map((e) => NotificationModel.fromJson(e as Map<String, dynamic>)).toList();
  }
}
