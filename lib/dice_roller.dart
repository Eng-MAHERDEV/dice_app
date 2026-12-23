import 'package:material_ui/material_ui.dart';

import 'dart:math';

final randomizer = Random();

class DiceRoller extends StatefulWidget {
  const DiceRoller({super.key});

  @override
  State<DiceRoller> createState() {
    return _DiceRoller();
  }

}

class _DiceRoller extends State<DiceRoller> {

  var currentDiceRoll = randomizer.nextInt(6) + 1;

  void rollDice() {
    setState(() {
      currentDiceRoll = randomizer.nextInt(6) + 1;
    });
  }
  @override
  Widget build (context) {
    return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/images/dice-$currentDiceRoll.png',
              width: 200,
            ),
            // const SizedBox(height: 20,), //It's another way to Add some padding Space between widgets
            TextButton(
              onPressed: rollDice, //rollDice or () {} //for NULL Value,
                style: TextButton.styleFrom(
                  padding: EdgeInsets.only(top: 20,
                  ),
                  foregroundColor: Colors.white,
                  textStyle: const TextStyle(
                    fontSize: 28,
                  ),
                ),
              child: Text('Roll Dice'),
            )
          ],
        );
  } 
}