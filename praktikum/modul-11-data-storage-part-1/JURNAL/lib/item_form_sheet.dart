// import 'package:flutter/material.dart';

// import 'sql_helper.dart';

// class ItemFormSheet extends StatefulWidget {
//   const ItemFormSheet({super.key, this.item});

//   final Map<String, dynamic>? item;

//   @override
//   State<ItemFormSheet> createState() => _ItemFormSheetState();
// }

// class _ItemFormSheetState extends State<ItemFormSheet> {
//   late final TextEditingController _titleController;
//   late final TextEditingController _descriptionController;
//   String? _titleError;
//   bool _isSaving = false;

//   bool get _isEdit => widget.item != null;

//   @override
//   void initState() {
//     super.initState();
//     _titleController = TextEditingController(
//       text: widget.item?['title'] as String? ?? '',
//     );
//     _descriptionController = TextEditingController(
//       text: widget.item?['description'] as String? ?? '',
//     );
//   }

//   @override
//   void dispose() {
//     _titleController.dispose();
//     _descriptionController.dispose();
//     super.dispose();
//   }

//   Future<void> _submit() async {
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
//     final descriptionValue = description.isEmpty ? null : description;
//     if (_isEdit) {
//       await SQLHelper.updateItem(
//         widget.item!['id'] as int,
//         title,
//         descriptionValue,
//       );
//     } else {
//       await SQLHelper.addItem(title, descriptionValue);
//     }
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
//           Text(
//             _isEdit ? 'Edit Data' : 'Tambah Data Baru',
//             textAlign: TextAlign.center,
//             style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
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
//             onPressed: _isSaving ? null : _submit,
//             child: Text(_isEdit ? 'Update' : 'Save'),
//           ),
//         ],
//       ),
//     );
//   }
// }
