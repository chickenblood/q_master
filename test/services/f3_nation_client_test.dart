import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_core_platform_interface/test.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:q_master/services/f3_nation_client.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setupFirebaseCoreMocks();

  const channel = BasicMessageChannel<Object?>(
    'dev.flutter.pigeon.cloud_functions_platform_interface.CloudFunctionsHostApi.call',
    StandardMessageCodec(),
  );
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  setUpAll(() async {
    await Firebase.initializeApp();
  });

  tearDown(() {
    messenger.setMockDecodedMessageHandler(channel, null);
  });

  test('requests date-only inclusive bounds and filters results', () async {
    Uri? requestedUri;
    messenger.setMockDecodedMessageHandler<Object?>(channel, (message) async {
      final arguments =
          (message as List<Object?>).single as Map<Object?, Object?>;
      expect(arguments['functionName'], 'getEventData');
      final parameters = arguments['parameters'] as Map<Object?, Object?>;
      requestedUri = Uri.parse(parameters['url'] as String);
      return [
        {
          'eventInstances': [
            {'id': 1, 'name': 'After', 'startDate': '2027-01-03'},
            {'id': 2, 'name': 'End', 'startDate': '2027-01-02'},
            {'id': 3, 'name': 'Before', 'startDate': '2026-12-30'},
            {'id': 4, 'name': 'Start', 'startDate': '2026-12-31'},
          ],
        },
      ];
    });

    final result = await F3NationClient().listAvailableDates(
      aoOrgId: 42,
      from: DateTime(2026, 12, 31, 23, 45),
      to: DateTime.utc(2027, 1, 2, 1, 30),
    );

    expect(requestedUri!.path, '/v1/event-instance');
    expect(requestedUri!.queryParameters, {
      'aoOrgId': '42',
      'pageSize': '20',
      'startDate': '2026-12-31',
      'startDateTo': '2027-01-02',
    });
    expect(result.map((event) => event.name), ['Start', 'End']);
  });
}
