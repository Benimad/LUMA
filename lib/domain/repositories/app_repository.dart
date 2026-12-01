import 'package:cycle_app/domain/entities/app_data.dart';

/// Storage boundary used by the application layer.
abstract interface class AppRepository {
  Future<AppData> load();
  Future<void> save(AppData data);
  Future<void> clear();
}
