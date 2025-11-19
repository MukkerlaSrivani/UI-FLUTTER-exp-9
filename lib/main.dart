// lib/main.dart
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:mockito/mockito.dart';

void main() => runApp(Experiment9());

class Experiment9 extends StatefulWidget {
  @override
  _Experiment9State createState() => _Experiment9State();
}

class _Experiment9State extends State<Experiment9> {
  String data = "Fetching...";

  Future<void> fetchData() async {
    final response = await http.get(Uri.parse("https://jsonplaceholder.typicode.com/posts/1"));
    final json = jsonDecode(response.body);
    setState(() {
      data = json["title"]; // Extract title
    });
  }

  @override
  void initState() {
    super.initState();
    fetchData(); // Fetch data automatically on load
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("Experiment 9: API Fetch")),
        body: Center(
          child: Text(
            data,
            style: TextStyle(fontSize: 20),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
