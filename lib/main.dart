import 'package:flutter/material.dart';
import 'dart:math'; 

void main() {
  runApp(const MaterialApp(
    home: DicePage(),
  ));
}

class DicePage extends StatefulWidget {
  const DicePage({super.key});

  @override
  State<DicePage> createState() => _DicePageState();
}

class _DicePageState extends State<DicePage> {
  int diceNumber = 1;

  void rollDice() {
    setState(() {
      diceNumber = Random().nextInt(6) + 1;
      print('Dice Number: $diceNumber');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color.fromARGB(255, 23, 148, 186), Colors.green], 
          ),
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                'assets/images/dice-$diceNumber.png',
                width: 200,
                height: 200,

              ),
              const SizedBox(height: 20),

              TextButton(
                onPressed: rollDice,
                style: TextButton.styleFrom(
                  backgroundColor: Colors.white, 
                  padding: const EdgeInsets.all(16), 
                  textStyle: const TextStyle(fontSize: 20),
                  
                ),
                child: const Text("Roll the Dice"), 
              ),
            ],
          ),
        ),
      ),
    );
  }
}