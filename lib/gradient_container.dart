import 'package:material_ui/material_ui.dart';
//import 'package:first_app/styled_text.dart';


const startAlignment = Alignment.topLeft;
const endAlignment = Alignment.bottomRight;

class GradientContainer extends StatelessWidget {

   GradientContainer(this.color1, this.color2, {super.key});

   GradientContainer.purple({super.key}) 
  : color1 = Colors.deepPurple,
   color2 = Colors.indigo;

  final Color color1;
  final Color color2;

  var activeDiceImge = 'assets/images/dice-2.png';

  void rollDice() {
    activeDiceImge = 'assets/images/dice-4.png';
  }
  @override
  Widget build(context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            color1,
            color2
          ],
          begin: startAlignment,
          end: endAlignment,
        ),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              activeDiceImge,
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
        ),
      ),
    );
  }
}

// class GradientContainer extends StatelessWidget {

//   const GradientContainer({super.key, required this.colors});

//Here is the Deffrient 
//   final List<Color> colors;

//   @override
//   Widget build(context) {
//     return Container(
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               colors: 
//               colors,
//               begin: startAlignment,
//               end: endAlignment,
//             ),
//           ),
//           child: const Center(
//             child: StyledText(
//             'Hello Flutter!'
//             ),
//           ),
//         );
//   }
// }
