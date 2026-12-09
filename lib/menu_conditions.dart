import 'package:flutter/material.dart';

class MenuConditions extends StatelessWidget {
  const MenuConditions({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('献立作成'),
      ),
      body: const Center(
        child: Text('献立の条件を選択する画面'),
      ),
    );
  }
}