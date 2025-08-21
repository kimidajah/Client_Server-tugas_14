import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: LazyLoadingDemo(),
  ));
}

class LazyLoadingDemo extends StatefulWidget {
  @override
  _LazyLoadingDemoState createState() => _LazyLoadingDemoState();
}

class _LazyLoadingDemoState extends State<LazyLoadingDemo> {
  List<String> _items = [];
  bool _isLoading = false;
  final int _increment = 100;
  final ScrollController _controller = ScrollController();

  @override
  void initState() {
    super.initState();
    _loadMore(); // load awal
    _controller.addListener(() {
      if (_controller.position.pixels == _controller.position.maxScrollExtent && !_isLoading) {
        _loadMore();
      }
    });
  }

  void _loadMore() async {
    setState(() => _isLoading = true);
    // Simulasi loading delay
    await Future.delayed(Duration(seconds: 2));
    List<String> newItems = List.generate(_increment, (index) => 'Produk ${_items.length + index + 1}');
    setState(() {
      _items.addAll(newItems);
      _isLoading = false;
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Lazy Loading Produk')),
      body: ListView.builder(
        controller: _controller,
        itemCount: _items.length + (_isLoading ? 1 : 0),
        itemBuilder: (context, index) {
          if (index < _items.length) {
            return ListTile(title: Text(_items[index]));
          } else {
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Center(child: CircularProgressIndicator()),
            );
          }
        },
      ),
    );
  }
}
