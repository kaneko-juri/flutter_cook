import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_cook/menu_result.dart';

class MenuConditions extends StatefulWidget {
  const MenuConditions({super.key});

  @override
  State<MenuConditions> createState() => MenuConditionsState();

  
}
class MenuConditionsState extends State<MenuConditions>{

  int selectedDays = 7;
  int selectedPeople = 1;
  int? budget;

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
                label: const Text('3日'),
                selected: selectedDays == 3,
                onSelected: (selected) {
                  setState(() {
                    selectedDays = 3;
                  });
                },
              ),
              const SizedBox(width: 10),

              ChoiceChip(
                label: const Text('5日'),
                selected: selectedDays == 5,
                onSelected: (selected) {
                  setState(() {
                    selectedDays = 5;
                  });
                },
              ),
              const SizedBox(width: 10),

              ChoiceChip(
                label: const Text('7日'),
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

          const SizedBox(height: 20),
          const Text('合計予算を設定してください'),
          const SizedBox(height: 10),

          SizedBox(
            width: 200,
            child: TextField(
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly
              ],
              onChanged: (value) {
                setState(() {
                  budget= int.tryParse(value);
                });
              },
            ),
          ),

          const SizedBox(height: 10),

            if (budget == null)
              const Text('予算未入力')
            else if (budget ==0)
              const Text('予算は1円以上で入力してください')
            else
              Text('設定予算：$budget円'),
          
          const SizedBox(height: 25),

          ElevatedButton(
            onPressed: (){
              final currentBudget = budget;

              if (currentBudget == null || currentBudget <= 0){
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('1円以上の予算を入力してください'),
                    ),
                );
                return;
              }
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MenuResult(
                    selectedDays: selectedDays,
                    selectedPeople: selectedPeople,
                    budget: budget!,
                  ),
                ),
              );
            },
            child: const Text('献立を作成する'),
            ),
        ],
      ),

    );
  }
}