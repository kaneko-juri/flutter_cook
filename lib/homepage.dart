import 'package:flutter/material.dart';
import 'package:flutter_cook/menu_conditions.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ホーム画面'),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(context, 
            MaterialPageRoute(builder: (context) => const MenuConditions(),
            ),
            );
            // ボタンを押したときの処理
          },
          child: const Text('献立を作成する'),
        ),
      ),
    );
  }
}
