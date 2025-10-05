import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nestafar/main.dart';
import 'package:nestafar/repositories/mock_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final repository = MockRepository();

  testWidgets('Restaurant app basic test', (WidgetTester tester) async {
    final originalProvider = debugNetworkImageHttpClientProvider;
    debugNetworkImageHttpClientProvider = () => MockHttpClient();
    await tester.pumpWidget(MyApp(repository: repository));
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    debugNetworkImageHttpClientProvider = originalProvider;
  });
}

class MockHttpClient implements HttpClient {
  @override
  Future<HttpClientRequest> openUrl(String method, Uri url) async {
    throw UnimplementedError();
  }

  @override
  noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
