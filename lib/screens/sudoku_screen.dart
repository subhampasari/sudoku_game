import 'package:flutter/material.dart';
import '../widgets/sudoku_board.dart';

class SudokuScreen extends StatelessWidget {

  final List<List<int>> board = List.generate(
    9,
    (_) => List.generate(9, (_) => 0),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Sudoku")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: SudokuBoard(board: board),
      ),
    );
  }
}