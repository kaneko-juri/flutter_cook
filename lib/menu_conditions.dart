import 'package:flutter/material.dart';

class MenuConditions extends StatefulWidget {
  const MenuConditions({super.key});

  @override
  State<MenuConditions> createState() => MenuConditionsState();

  
}
class MenuConditionsState extends State<MenuConditions>{

  int selectedDays = 7;
  int selectedPeople = 1;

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
          const SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ChoiceChip(
                label: const SizedBox(
                  width: 40,
                  child: Text(
                    '3日',
                    textAlign: TextAlign.center,
                  ),
                ),
                selected: selectedDays == 3,
                onSelected: (selected) {
                  setState(() {
                    selectedDays = 3;
                  });
                },
              ),
              const SizedBox(width: 10),

              ChoiceChip(
                label: const SizedBox(
                  width: 40,
                  child: Text(
                    '5日',
                    textAlign: TextAlign.center,
                  ),
                ),
                selected: selectedDays == 5,
                onSelected: (selected) {
                  setState(() {
                    selectedDays = 5;
                  });
                },
              ),
              const SizedBox(width: 10),

              ChoiceChip(
                label: const SizedBox(
                  width: 40,
                  child: Text(
                    '7日',
                    textAlign: TextAlign.center,
                  ),
                ),
                selected: selectedDays == 7,
                onSelected: (selected) {
                  setState(() {
                    selectedDays = 7;
                  });
                },
              ),
              const SizedBox(width: 10),
            ],
          ),
          const SizedBox(height: 10),
          Text('選択日数：$selectedDays日'),

          const SizedBox(height: 15),
          const Text('献立を作成する人数'),
          const SizedBox(height: 10),
          
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ChoiceChip(
                label: const Text('1人'),
                selected: selectedPeople == 1,
                onSelected: (value) {
                  setState(() {
                    selectedPeople = 1;
                  });
                },
              ),
              const SizedBox(width: 10),

              ChoiceChip(
                label: const Text('2人'),
                selected: selectedPeople == 2,
                onSelected: (value) {
                  setState(() {
                    selectedPeople = 2;
                  });
                },
              ),
              const SizedBox(width: 10),

              ChoiceChip(
                label: const Text('3人'),
                selected: selectedPeople == 3,
                onSelected: (value) {
                  setState(() {
                    selectedPeople = 3;
                  });
                },
              ),
              const SizedBox(width: 10),

              ChoiceChip(
                label: const Text('4人'),
                selected: selectedPeople == 4,
                onSelected: (value) {
                  setState(() {
                    selectedPeople = 4;
                  });
                },
              ),
              const SizedBox(width: 10),

            ],
          ),
          
          const SizedBox(height: 10),
          Text('選択人数：$selectedPeople人'),
        

        

        ],
      ),
    );
  }
}