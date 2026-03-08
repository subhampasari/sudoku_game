import 'package:flutter/material.dart';

class SudokuBoard extends StatefulWidget {
  final List<List<int>> board;

  SudokuBoard({required this.board});

  @override
  State<SudokuBoard> createState() => _SudokuBoardState();
}

class _SudokuBoardState extends State<SudokuBoard> {
  int? selectedRow;
  int? selectedCol;

  Border _getCellBorder(int row, int col) {
    double top = row == 0 ? 2 : (row % 3 == 0 ? 1 : 0.5);
    double bottom = row == 8 ? 2 : (row % 3 == 2 ? 1 : 0.5);
    double left = col == 0 ? 2 : (col % 3 == 0 ? 1 : 0.5);
    double right = col == 8 ? 2 : (col % 3 == 2 ? 1 : 0.5);

    return Border(
      top: BorderSide(color: Colors.black, width: top),
      bottom: BorderSide(color: Colors.black, width: bottom),
      left: BorderSide(color: Colors.black, width: left),
      right: BorderSide(color: Colors.black, width: right),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: AspectRatio(
            aspectRatio: 1,
            child: GridView.builder(
              physics: NeverScrollableScrollPhysics(),
              itemCount: 81,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 9,
              ),
              itemBuilder: (context, index) {
                int row = index ~/ 9;
                int col = index % 9;
                bool isSelected = selectedRow == row && selectedCol == col;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedRow = row;
                      selectedCol = col;
                    });
                  },
                  child: AnimatedContainer(
                    duration: Duration(milliseconds: 200),
                    decoration: BoxDecoration(
                      border: _getCellBorder(row, col),
                      color: isSelected ? const Color.fromARGB(255, 170, 175, 179): Colors.white,
                    ),
                    child: Center(
                      child: Text(
                        widget.board[row][col] == 0 ? "" : widget.board[row][col].toString(),
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        SizedBox(height: 16),
        if (selectedRow != null && selectedCol != null)
          Container(
            padding: EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Cell (${selectedRow! + 1}, ${selectedCol! + 1})",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 12),
                GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 5,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8,
                  ),
                  itemCount: 10,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          if (index == 0) {
                            widget.board[selectedRow!][selectedCol!] = 0;
                          } else {
                            widget.board[selectedRow!][selectedCol!] = index;
                          }
                        });
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 170, 175, 179),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: Text(
                            index == 0 ? "Clear" : index.toString(),
                            style: TextStyle(color: const Color.fromARGB(255, 0, 0, 0), fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
      ],
    );
  }
}