import 'package:flutter/material.dart';
import 'package:notesapp2/components/my_button.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //logo
            Icon(Icons.notes, size: 100, color: Colors.grey.shade900),
            SizedBox(height: 15),
            //title
            FittedBox(
              child: Text(
                'Notes app',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
            ),
            SizedBox(height: 5),
            //subtitle
            FittedBox(
              child: Text(
                'Remember what you do everyday',
                style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
              ),
            ),
            SizedBox(height: 30),
            //enter button
            MyButton(
              onTap: () {
                Navigator.pushReplacementNamed(context, 'notesPage');
              },
              child: Icon(Icons.arrow_forward),
            ),
          ],
        ),
      ),
    );
  }
}
