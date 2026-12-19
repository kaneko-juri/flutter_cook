import 'package:flutter/material.dart';

class MenuResult extends StatelessWidget {
  final int selectedDays;
  final int selectedPeople;
  final int budget;
  const MenuResult({
    super.key,
    required this.selectedDays,
    required this.selectedPeople,
    required this.budget,
  });

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: const Text('献立作成結果'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('日数：$selectedDays日'),
            Text('人数：$selectedPeople人'),
            Text('予算：$budget円'),
          ],
        )
      ),
    );
  }
}