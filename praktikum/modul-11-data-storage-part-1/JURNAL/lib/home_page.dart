// import 'package:flutter/material.dart';

// import 'delete_dialog.dart';
// import 'item_card.dart';
// import 'item_form_sheet.dart';
// import 'sql_helper.dart';

// class HomePage extends StatefulWidget {
//   const HomePage({super.key});

//   @override
//   State<HomePage> createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   List<Map<String, dynamic>> _items = [];
//   bool _isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     _refreshItems();
//   }

//   Future<void> _refreshItems() async {
//     final data = await SQLHelper.readItem();
//     if (!mounted) return;
//     setState(() {
//       _items = data;
//       _isLoading = false;
//     });
//   }

//   void _showMessage(String message) {
//     ScaffoldMessenger.of(context)
//       ..hideCurrentSnackBar()
//       ..showSnackBar(SnackBar(content: Text(message)));
//   }

//   Future<void> _showForm([Map<String, dynamic>? item]) async {
//     final saved = await showModalBottomSheet<bool>(
//       context: context,
//       isScrollControlled: true,
//       showDragHandle: true,
//       builder: (context) => ItemFormSheet(item: item),
//     );
//     if (saved != true || !mounted) return;
//     await _refreshItems();
//     if (!mounted) return;
//     _showMessage(
//       item == null ? 'Data berhasil disimpan' : 'Data berhasil diperbarui',
//     );
//   }

//   Future<void> _deleteItem(int id) async {
//     final confirmed = await showDeleteDialog(context);
//     if (!confirmed) return;
//     await SQLHelper.deleteItem(id);
//     await _refreshItems();
//     if (!mounted) return;
//     _showMessage('Data berhasil dihapus');
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(
//           'Jurnal 11 - SQFlite',
//           style: TextStyle(fontWeight: FontWeight.bold),
//         ),
//         centerTitle: true,
//       ),
//       body: _buildBody(),
//       floatingActionButton: FloatingActionButton(
//         onPressed: _showForm,
//         child: const Icon(Icons.add),
//       ),
//     );
//   }

//   Widget _buildBody() {
//     if (_isLoading) {
//       return const Center(child: CircularProgressIndicator());
//     }
//     if (_items.isEmpty) {
//       return const Center(
//         child: Text('Belum ada data', style: TextStyle(color: Colors.grey)),
//       );
//     }
//     return ListView.builder(
//       padding: const EdgeInsets.all(16),
//       itemCount: _items.length,
//       itemBuilder: (context, index) {
//         final item = _items[index];
//         return ItemCard(
//           item: item,
//           onEdit: () => _showForm(item),
//           onDelete: () => _deleteItem(item['id'] as int),
//         );
//       },
//     );
//   }
// }
