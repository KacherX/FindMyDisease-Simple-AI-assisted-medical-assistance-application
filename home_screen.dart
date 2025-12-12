import 'dart:convert';

import 'package:findmydisease/health_form_screen.dart';
import 'package:findmydisease/history_page.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Map<String, String>> history = []; // geçmişi burada tutuyoruz

  void _loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final historyString = prefs.getString('history');
    if (historyString != null) {
      final List decoded = jsonDecode(historyString);
      setState(() {
        history = decoded.map<Map<String, String>>((item) => Map<String, String>.from(item)).toList();
      });
    }
  }

  void goToFormScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => HealthFormScreen(history: history),
      ),
    );
  }

  void goToHistory() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => HistoryPage(history: history),
      ),
    );
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _loadHistory();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Center(child: Text('Ana Ekran', style: TextStyle(fontWeight: FontWeight.bold))),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: goToFormScreen,
              child: Text('AI Sağlık Danışmanı'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: goToHistory,
              child: Text('Geçmiş Sorgular'),
            ),
          ],
        ),
      ),
    );
  }
}
