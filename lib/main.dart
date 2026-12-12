import 'package:material_ui/material_ui.dart';
import 'package:first_app/gradient_container.dart';

void main() {
  runApp(
       MaterialApp(
        home: Scaffold(
        body: GradientContainer.purple(),
      ),
    ),
  );
}