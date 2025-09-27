import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:tutorial_flutter/model/card_form_data.dart';

Future<CardFormData?> showCreateCardBottomSheet(BuildContext context) {
  return showModalBottomSheet<CardFormData>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) => const CreateNewCardDialog(),
  );
}


class CreateNewCardDialog extends StatelessWidget{
  const CreateNewCardDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.of(context).viewInsets.bottom;
    return Padding(
        padding: EdgeInsets.only(bottom: bottom),
      child: Container(
        decoration: const BoxDecoration(
          color: Color(0xffd9d9d9),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
          )
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
            child: _CreateCardContent(),
          )
        ),
      ),
    );
  }
}

class _CreateCardContent extends StatefulWidget {
  @override
  State<_CreateCardContent> createState() => _CreateCardContentState();
}

class _CreateCardContentState extends State<_CreateCardContent> {
  final TextEditingController _questionCtrl = TextEditingController();
  final TextEditingController _answerCtrl = TextEditingController();

  @override
  void dispose() {
    _questionCtrl.dispose();
    _answerCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Text(
          'Create New Card',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xff0d243d),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _questionCtrl,
          cursorColor: Colors.black,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.black
          ),
          decoration: InputDecoration(
            hintText: 'Enter question',
            hintStyle: TextStyle(
              fontSize: 14,
              color: const Color(0xff0d243d).withOpacity(0.4),
            ),
            border: InputBorder.none, // bo gach chan mac dinh
            isDense:  true,  // giam padding vertical mac dinh
            contentPadding: const EdgeInsets.symmetric(vertical: 12), // padding vertical
            filled: true,
            fillColor: Colors.white,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: const Color(0xff0d243d).withOpacity(0.2),
                width: 1,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: const Color(0xff0d243d).withOpacity(0.5),
                width: 1.5,
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _answerCtrl,
          cursorColor: Colors.black,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.black
          ),
          decoration: InputDecoration(
            hintText: 'Enter answer',
            hintStyle: TextStyle(
              fontSize: 14,
              color: const Color(0xff0d243d).withOpacity(0.4),
            ),
            border: InputBorder.none, // bo gach chan mac dinh
            isDense:  true,  // giam padding vertical mac dinh
            contentPadding: const EdgeInsets.symmetric(vertical: 12), // padding vertical
            filled: true,
            fillColor: Colors.white,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: const Color(0xff0d243d).withOpacity(0.2),
                width: 1,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: const Color(0xff0d243d).withOpacity(0.5),
                width: 1.5,
              ),
            ),
          ),
          maxLines: null,
        ),
        const SizedBox(height: 40),
        SizedBox(
          height: 48,
          child: ElevatedButton(
            onPressed: () {
              if (_questionCtrl.text.trim().isNotEmpty || _answerCtrl.text.trim().isNotEmpty) {
                final title = _questionCtrl.text.trim();
                final description = _answerCtrl.text.trim();
                final cardData = CardFormData(title: title, description: description);
                Navigator.of(context).pop(cardData);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2E82DB), // 2E82DB
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Add New Card'),
          ),
        ),
        const SizedBox(height: 40),
      ],
    );
  }
}