import 'package:flutter/material.dart';

Future<String?> showCreateDeckBottomSheet(BuildContext context) {
  return showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) => const CreateNewDeckDialog(),
  );
}

class CreateNewDeckDialog extends StatelessWidget {
  const CreateNewDeckDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery
        .of(context)
        .viewInsets
        .bottom;
    return Padding(
        padding: EdgeInsets.only(bottom: bottom),
        child: Container(
          decoration: const BoxDecoration(
            color: Color(0xFFD9D9D9),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
            ),
          ),
          child: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
                child: _CreateDeckContent(),
              )
          ),
        )
    );
  }
}

class _CreateDeckContent extends StatefulWidget {
  @override
  State<_CreateDeckContent> createState() => _CreateDeckContentState();
}

class _CreateDeckContentState extends State<_CreateDeckContent> {
  final TextEditingController _nameCtrl = TextEditingController();


  @override
  void dispose() {
    _nameCtrl.dispose(); // Thêm dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(height: 24),
        const Text(
          'Create new deck',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
          textAlign: TextAlign.left,
        ),
        const SizedBox(height: 40),
        // Khung có stroke: 000000 16%
        TextField(
          controller: _nameCtrl,
          decoration: InputDecoration(
            hintText: 'Deck name',
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Color(0x29000000)), // 16% black
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Color(0x29000000), width: 1.5),
            ),
          ),
          style: const TextStyle(color: Colors.black, fontSize: 14),
        ),

        const SizedBox(height: 40),
        SizedBox(
          height: 48,
          child: ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop(_nameCtrl.text.trim());
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2E82DB), // 2E82DB
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Add Deck'),
          ),
        ),
        const SizedBox(height: 40),
      ],
    );
  }


}