import 'package:flutter/material.dart';

import 'catalog_shell.dart';

void runCatalogApp() {
  runApp(const CatalogApp());
}

void main() {
  runCatalogApp();
}

class CatalogApp extends StatelessWidget {
  const CatalogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CatalogShell(),
    );
  }
}
