import 'package:flutter/material.dart';

void main() {
  runApp(OneGalleryApp());
}

class OneGalleryApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('One Gallery')),
        body: Center(child: Text('One Gallery Ready')),
      ),
    );
  }
}
