import 'package:flutter/material.dart';

class MenuConditions extends StatefulWidget {
  const MenuConditions({super.key});

  @override
  State<MenuConditions> createState() => MenuConditionsState();

  
}
class MenuConditionsState extends State<MenuConditions>{

  int selectedDays = 7;

@override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('献立作成'),
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          const Text('献立を作成する日数'),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ChoiceChip(
                label: const Text('3日'),
                selected: selectedDays == 3,
                onSelected: (selected) {
                  setState(() {
                    selectedDays = 3;
                  });
                },
              ),

              ChoiceChip(
                label: const Text('5日'),
                selected: selectedDays == 5,
                onSelected: (selected) {
                  setState(() {
                    selectedDays = 5;
                  });
                },
              ),
              ChoiceChip(
                label: const Text('7日'),
                selected: selectedDays == 7,
                onSelected: (selected) {
                  setState(() {
                    selectedDays = 7;
                  });
                },
              ),
            ],
          ),

          Text('選択日数：$selectedDays日'),

        ],
      ),
    );
  }
}