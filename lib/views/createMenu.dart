import 'package:flutter/material.dart';

class CreateMenu extends StatefulWidget {
  final Function(String title, String body) onSave;
  final String initialTitle;
  final String initialBody;

  const CreateMenu({
    super.key,
    required this.onSave,
    this.initialTitle = '',
    this.initialBody = '',
  });

  @override
  State<CreateMenu> createState() => _CreateMenuState();
}

class _CreateMenuState extends State<CreateMenu> {
  late TextEditingController _titleController;
  late TextEditingController _bodyController;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.initialTitle);
    _bodyController = TextEditingController(text: widget.initialBody);
    _titleController.addListener(() => setState(() {}));
    _bodyController.addListener(() => setState(() {}));
  }

  void _save() {
    widget.onSave(
      _titleController.text.trim(),
      _bodyController.text.trim(),
    );
    Navigator.pop(context);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A1A),
      body: Column(
        children: [
          _NavigationButton(context),
          SizedBox(height: 15),
          _TitleInput(),
          SizedBox(height: 15),
          Expanded(child: _BodyInput()),
        ],
      ),
    );
  }

  Padding _NavigationButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 30, right: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              iconSize: 30,
              shape: CircleBorder(),
              backgroundColor: Color(0xFF1A1A1A),
              foregroundColor: Colors.white,
              side: BorderSide(color: Colors.grey),
            ),
            onPressed: () => Navigator.pop(context),
            child: Icon(Icons.arrow_back),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              iconSize: 30,
              shape: CircleBorder(),
              backgroundColor: Color(0xFF1A1A1A),
              side: BorderSide(
                color: _titleController.text.trim().isNotEmpty &&
                        _bodyController.text.trim().isNotEmpty
                    ? Colors.white
                    : Colors.grey,
              ),
            ),
            onPressed: () {
              if (_titleController.text.trim().isNotEmpty &&
                  _bodyController.text.trim().isNotEmpty) {
                _save();
              }
            },
            child: Icon(
              Icons.check,
              color: _titleController.text.trim().isNotEmpty &&
                      _bodyController.text.trim().isNotEmpty
                  ? Colors.white
                  : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Padding _BodyInput() {
    return Padding(
      padding: const EdgeInsets.only(left: 30, right: 30),
      child: TextField(
        maxLines: null,
        controller: _bodyController,
        style: TextStyle(color: Colors.white, fontSize: 18),
        decoration: InputDecoration(
          hintText: 'Put Something Down',
          border: InputBorder.none,
          hintStyle: TextStyle(fontSize: 18),
        ),
      ),
    );
  }

  Padding _TitleInput() {
    return Padding(
      padding: const EdgeInsets.only(left: 30),
      child: TextField(
        controller: _titleController,
        style: TextStyle(color: Colors.white, fontSize: 30),
        decoration: InputDecoration(
          hintText: 'Title',
          border: InputBorder.none,
          hintStyle: TextStyle(fontSize: 30),
        ),
      ),
    );
  }
}