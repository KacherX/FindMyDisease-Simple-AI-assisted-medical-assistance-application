import 'dart:convert';

import 'package:findmydisease/connect_OpenAI.dart';
import 'package:findmydisease/result_page.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HealthFormScreen extends StatefulWidget {
  final List<Map<String, String>> history;
  const HealthFormScreen({super.key, required this.history});

  @override
  _HealthFormScreenState createState() => _HealthFormScreenState();
}

class _HealthFormScreenState extends State<HealthFormScreen> {
  late List<Map<String, String>> history;
  final _formKey = GlobalKey<FormState>();

  TextEditingController ageController = TextEditingController();
  TextEditingController symptomController = TextEditingController();
  String selectedGender = 'Erkek';

  bool submitted = false;

  void _saveHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('history', jsonEncode(history));
  }

  void findDisease() async {
    String age = ageController.text.trim();
    String gender = selectedGender;
    String symptoms = symptomController.text.trim();

    if (submitted) {
      return;
    }
    if (age.isEmpty || symptoms.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Lütfen tüm alanları doldurun')),
      );
      return;
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Isleminiz gerceklesiyor.')),
      );
    }

    submitted = true;

    String result = await ConnectOpenAI().findDisease(age: age, gender: gender, symptoms: symptoms);
    final now = DateTime.now();
    final formattedDate =
        "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} ${now.hour}:${now.minute.toString().padLeft(2, '0')}";
    setState(() {
      history.add({
        "date": formattedDate,
        "symptoms": symptoms,
        "result": result,
      });
    });
    _saveHistory();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultPage(result: result),
      ),
    );

    submitted = false;
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    history = widget.history;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AI Sağlık Danışmanı', style: TextStyle(fontWeight: FontWeight.bold))),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Yaş', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
                TextFormField(
                  controller: ageController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(hintText: 'Örn: 30'),
                ),
                const SizedBox(height: 25),
                const Text('Cinsiyet', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
                DropdownButton<String>(
                  value: selectedGender,
                  onChanged: (String? newValue) {
                    setState(() {
                      selectedGender = newValue!;
                    });
                  },
                  items: <String>['Erkek', 'Kadın', 'Diğer'].map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 25),
                const Text('Semptomlar', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
                TextFormField(
                  controller: symptomController,
                  maxLines: 1,
                  decoration: InputDecoration(
                    hintText: 'Örn: boğaz ağrısı, baş ağrısı, mide bulantısı',
                  ),
                ),
                SizedBox(height: 24),
                Center(
                  child: ElevatedButton(
                    onPressed: findDisease,
                    child: Text('Hastalığımı Bul'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
