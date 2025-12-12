import 'package:findmydisease/result_page.dart';
import 'package:flutter/material.dart';

class HistoryPage extends StatelessWidget {
  final List<Map<String, String>> history;

  const HistoryPage({super.key, required this.history});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Geçmiş Sorgular', style: TextStyle(fontWeight: FontWeight.bold))),
      body: history.isEmpty
          ? const Center(child: Text('Henüz sorgu yok.'))
          : ListView.builder(
              itemCount: history.length,
              itemBuilder: (context, index) {
                final item = history[history.length - index - 1];
                final date = item["date"] ?? "";
                final symptoms = item["symptoms"] ?? "";
                final result = item["result"] ?? "";

                return ListTile(
                  title: Text("$date: $symptoms", style: TextStyle(fontWeight: FontWeight.w500)),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ResultPage(result: result),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}
