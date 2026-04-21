import 'package:flutter/material.dart';
import '../../controller/dictionary_controller.dart';
import '../../data/models/dictionary.dart';

class DictionaryScreen extends StatefulWidget {
  @override
  State<DictionaryScreen> createState() => _DictionaryScreenState();
}

class _DictionaryScreenState extends State<DictionaryScreen> {
  final controller = DictionaryController();
  final searchController = TextEditingController();

  List<Dictionary> results = [];

  @override
  void initState() {
    super.initState();
    controller.init(); // load JSON lần đầu
  }

  void search(String text) async {
    if (text.isEmpty) {
      setState(() => results = []);
      return;
    }

    final data = await controller.search(text);
    setState(() => results = data);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Dictionary Offline')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: 'Nhập từ...',
                border: OutlineInputBorder(),
              ),
              onChanged: search,
            ),
            SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: results.length,
                itemBuilder: (_, i) {
                  final item = results[i];
                  return ListTile(
                    title: Text(item.word),
                    subtitle: Text(item.meaning),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}