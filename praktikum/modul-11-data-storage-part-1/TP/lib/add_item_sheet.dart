// import 'package:flutter/material.dart';

// import 'sql_helper.dart';

// class AddItemSheet extends StatefulWidget {
//   const AddItemSheet({super.key});

//   @override
//   State<AddItemSheet> createState() => _AddItemSheetState();
// }

// class _AddItemSheetState extends State<AddItemSheet> {
//   final _titleController = TextEditingController();
//   final _descriptionController = TextEditingController();
//   String? _titleError;
//   bool _isSaving = false;

//   @override
//   void dispose() {
//     _titleController.dispose();
//     _descriptionController.dispose();
//     super.dispose();
//   }

//   Future<void> _save() async {
//     final title = _titleController.text.trim();
//     final description = _descriptionController.text.trim();
//     if (title.isEmpty) {
//       setState(() => _titleError = 'Title tidak boleh kosong');
//       return;
//     }
//     setState(() {
//       _titleError = null;
//       _isSaving = true;
//     });
//     await SQLHelper.addItem(title, description.isEmpty ? null : description);
//     if (!mounted) return;
//     Navigator.of(context).pop(true);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.fromLTRB(
//         16,
//         0,
//         16,
//         MediaQuery.of(context).viewInsets.bottom + 16,
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         crossAxisAlignment: CrossAxisAlignment.stretch,
//         children: [
//           const Text(
//             'Tambah Data Baru',
//             textAlign: TextAlign.center,
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//           ),
//           const SizedBox(height: 16),
//           TextField(
//             key: const Key('title-field'),
//             controller: _titleController,
//             decoration: InputDecoration(
//               labelText: 'Title',
//               border: const OutlineInputBorder(),
//               errorText: _titleError,
//             ),
//           ),
//           const SizedBox(height: 12),
//           TextField(
//             key: const Key('description-field'),
//             controller: _descriptionController,
//             maxLines: 3,
//             decoration: const InputDecoration(
//               labelText: 'Description',
//               border: OutlineInputBorder(),
//               alignLabelWithHint: true,
//             ),
//           ),
//           const SizedBox(height: 16),
//           FilledButton(
//             onPressed: _isSaving ? null : _save,
//             child: const Text('Save'),
//           ),
//         ],
//       ),
//     );
//   }
// }
