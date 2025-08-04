import 'package:flutter/material.dart';

class Notes extends StatefulWidget {
  const Notes({super.key});

  @override
  State<Notes> createState() => _NotesState();
}

class _NotesState extends State<Notes> {
  final _textEditController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    bool isDark = MediaQuery.of(context).platformBrightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark ? Colors.black : Colors.white,
      appBar: AppBar(title: GestureDetector(child: Icon(Icons.edit))),
      body: Container(
        decoration: BoxDecoration(),

        child: Column(
          children: [
            Expanded(
              child: TextFormField(
                textAlign: TextAlign.justify,
                controller: _textEditController,
                maxLines: 100,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
