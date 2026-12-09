// import 'package:flutter/material.dart';

// import 'add_item_sheet.dart';
// import 'item_card.dart';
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

//   Future<void> _showForm() async {
//     final saved = await showModalBottomSheet<bool>(
//       context: context,
//       isScrollControlled: true,
//       showDragHandle: true,
//       builder: (context) => const AddItemSheet(),
//     );
//     if (saved != true || !mounted) return;
//     await _refreshItems();
//     if (!mounted) return;
//     ScaffoldMessenger.of(context)
//         .showSnackBar(const SnackBar(content: Text('Data berhasil disimpan')));
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(
//           'TP Modul 11 - SQFlite',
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
//       itemBuilder: (context, index) => ItemCard(item: _items[index]),
//     );
//   }
// }
