import 'package:flutter/material.dart';
import 'second_screen.dart'; // імпорт другого екрану

class FirstScreen extends StatefulWidget {
  @override
  _FirstScreenState createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> {
  final TextEditingController _textController = TextEditingController();
  double _fontSize = 16; // початковий розмір тексту

  void _showDialog(String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        content: Text(message),
        actions: [
          TextButton(
            child: Text('OK'),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  Future<void> _goToPreview() async {
    final text = _textController.text;

    // Переходимо на другий екран та чекаємо результат
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SecondScreen(text: text, fontSize: _fontSize),
      ),
    );

    // Обробка поверненого результату
    if (result == 'ok') {
      _showDialog('Cool!');
    } else if (result == 'cancel') {
      _showDialog('Let’s try something else');
    } else {
      _showDialog("Don't know what to say");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Input Screen')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _textController,
              decoration: InputDecoration(labelText: 'Enter text'),
            ),
            SizedBox(height: 32),
            Text('Font size: ${_fontSize.toInt()}'),
            Slider(
              value: _fontSize,
              min: 10,
              max: 50,
              divisions: 40,
              label: _fontSize.toInt().toString(),
              onChanged: (value) {
                setState(() {
                  _fontSize = value;
                });
              },
            ),
            SizedBox(height: 32),
            ElevatedButton(
              onPressed: _goToPreview,
              child: Text('Preview'),
            ),
          ],
        ),
      ),
    );
  }
}
