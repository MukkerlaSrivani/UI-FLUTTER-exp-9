import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:exp_9/main.dart'; // <-- change this
import 'package:mockito/mockito.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class MockHttpClient extends Mock implements http.Client {}

void main() {
  testWidgets("Initial UI shows 'Fetching...'", (tester) async {
    await tester.pumpWidget(Experiment9());
    expect(find.text("Fetching..."), findsOneWidget);
  });

  testWidgets("Mock API updates UI", (tester) async {
    final mockClient = MockHttpClient();

    when(mockClient.get(Uri.parse("https://jsonplaceholder.typicode.com/posts/1")))
        .thenAnswer((_) async => http.Response(jsonEncode({"title": "Mock API Response"}), 200));

    await tester.pumpWidget(MaterialApp(
      home: TestMockApiScreen(client: mockClient),
    ));

    expect(find.text("Fetching..."), findsOneWidget);

    await tester.pumpAndSettle();

    expect(find.text("Mock API Response"), findsOneWidget);
  });
}

class TestMockApiScreen extends StatefulWidget {
  final http.Client client;
  const TestMockApiScreen({required this.client});

  @override
  _TestMockApiScreenState createState() => _TestMockApiScreenState();
}

class _TestMockApiScreenState extends State<TestMockApiScreen> {
  String data = "Fetching...";

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  Future<void> fetchData() async {
    final response = await widget.client
        .get(Uri.parse("https://jsonplaceholder.typicode.com/posts/1"));
    final json = jsonDecode(response.body);
    setState(() => data = json["title"]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text(data)),
    );
  }
}
