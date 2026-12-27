// Example: credentials come from HITECHCLOUD_STATUS_PAGE_KEY.
// Run: dart run example/example.dart
import 'package:hitechcloud_status_page/hitechcloud_status_page.dart';

Future<void> main() async {
  final client = StatusPage();
  try {
    print('Client ready: ${client.transport.baseUrl}');
  } on ApiException catch (e) {
    print('HTTP ${e.status} ${e.code ?? ''}: ${e.message}');
  } finally {
    client.close();
  }
}
