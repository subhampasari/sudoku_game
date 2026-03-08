import 'package:flutter/material.dart';
import 'package:sudoku_game/screens/sudoku_screen.dart';

void main() {
  runApp(SudokuApp());
}

class SudokuApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sudoku',
      debugShowCheckedModeBanner: false,
      home: SudokuPage(),
    );
  }
}

class SudokuPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SudokuScreen();
  }
}