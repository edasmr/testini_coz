import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/test_model.dart';
import 'test_solve_screen.dart';

class TestListPage extends StatefulWidget {
  final String lessonName;

  const TestListPage({
    super.key,
    required this.lessonName,
  });

  @override
  State<TestListPage> createState() => _TestListPageState();
}

class _TestListPageState extends State<TestListPage> {
  late Future<List<TestModel>> _testsFuture;

  @override
  void initState() {
    super.initState();
    _testsFuture = _loadTests();
  }

  Future<List<TestModel>> _loadTests() async {
    final snapshot = await FirebaseFirestore.instance
        .collection('tests')
        .where('lessonName', isEqualTo: widget.lessonName)
        .get();

    return snapshot.docs
        .map((e) => TestModel.fromFirestore(e.data(), e.id))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${widget.lessonName} Testleri')),
      body: FutureBuilder<List<TestModel>>(
        future: _testsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text('Bir hata oluştu'));
          }

          final tests = snapshot.data ?? [];

          if (tests.isEmpty) {
            return const Center(child: Text('Test bulunamadı'));
          }

          return ListView.builder(
            itemCount: tests.length,
            itemBuilder: (context, index) {
              final test = tests[index];

              return ListTile(
                title: Text(test.title),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => TestSolveScreen(
                        classLevel: 8,
                        lessonId: test.id,
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
