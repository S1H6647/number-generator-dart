import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:number_generator/widgets/my_container.dart';
import 'package:number_generator/widgets/my_iconbutton.dart';
import 'package:number_generator/widgets/my_richtext.dart';

class NumberGeneratorPage extends StatefulWidget {
  const NumberGeneratorPage({super.key});

  @override
  State<NumberGeneratorPage> createState() => _NumberGeneratorPageState();
}

class _NumberGeneratorPageState extends State<NumberGeneratorPage> {
  final bgColor = Colors.blue[100];
  final fgColor = Colors.blue[900];

  final TextStyle midTextStyle = TextStyle(
    fontSize: 24,
    fontWeight: .bold,
    color: Colors.blue[900],
  );
  final TextStyle bigTextStyle = TextStyle(
    fontSize: 32,
    fontWeight: .bold,
    color: Colors.black,
  );

  final _random = Random();
  final TextEditingController firstNumController = TextEditingController(
    text: "0",
  );
  final TextEditingController secondNumController = TextEditingController(
    text: "0",
  );

  int _correct = 0;
  int _incorrect = 0;
  String _result = "";

  @override
  void initState() {
    super.initState();
    generateRandomNumber();
  }

  int _differentRandomFrom(int other) {
    final num = _random.nextInt(99);
    return num >= other ? num + 1 : num;
  }

  void generateRandomNumber() {
    setState(() {
      final first = _random.nextInt(100);
      final second = _differentRandomFrom(first);
      setState(() {
        firstNumController.text = first.toString();
        secondNumController.text = second.toString();
      });
    });
  }

  void choose(bool pickedFirst) {
    if (_result.isNotEmpty) return;

    final first = int.parse(firstNumController.text);
    final second = int.parse(secondNumController.text);
    final pickedGreater = pickedFirst ? first > second : second > first;
    setState(() {
      if (pickedGreater) {
        _correct++;
      } else {
        _incorrect++;
      }
      if (_correct >= 5) {
        _result = "You won!";
      } else if (_incorrect >= 5) {
        _result = "You lost!";
      }
    });
    if (_result.isEmpty) generateRandomNumber();
  }

  void reset() {
    setState(() {
      _correct = 0;
      _incorrect = 0;
      _result = "";
    });
    generateRandomNumber();
  }

  @override
  void dispose() {
    firstNumController.dispose();
    secondNumController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Number Generator"),
        centerTitle: true,
        backgroundColor: bgColor,
        foregroundColor: fgColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: .spaceAround,
          children: [
            Column(
              spacing: 24,
              mainAxisAlignment: .spaceAround,
              children: [
                Row(
                  mainAxisAlignment: .spaceEvenly,
                  children: [
                    MyContainer(
                      height: 180,
                      weight: 180,
                      text: firstNumController.text,
                      onTap: () => generateRandomNumber(),
                    ),

                    MyContainer(
                      height: 180,
                      weight: 180,
                      text: secondNumController.text,
                      onTap: () => generateRandomNumber(),
                    ),
                  ],
                ),

                Row(
                  mainAxisAlignment: .spaceAround,
                  children: [
                    MyIconbutton(isFirst: true, fn: choose),

                    MyIconbutton(isFirst: false, fn: choose),
                  ],
                ),
              ],
            ),

            Column(
              spacing: 22,
              children: [
                Text(
                  "Which number is greater?",
                  style: midTextStyle,
                ),
                Row(
                  mainAxisAlignment: .center,
                  spacing: 24,
                  children: [
                    MyRichtext(text: "Correct", value: _correct),
                    MyRichtext(
                      text: "Incorrect",
                      value: _incorrect,
                      isError: true,
                    ),
                  ],
                ),

                Text(
                  _result,
                  style: bigTextStyle.copyWith(
                    color: _result == "You won!"
                        ? Colors.green[900]
                        : _result == "You lost!"
                        ? Colors.red[900]
                        : Colors.black,
                  ),
                ),
              ],
            ),

            ElevatedButton(
              onPressed: () => reset(),
              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(bgColor),
                foregroundColor: WidgetStatePropertyAll(fgColor),
                minimumSize: WidgetStatePropertyAll(Size.fromHeight(48)),
              ),
              child: Text(
                "Reset",
                style: TextStyle(fontWeight: .bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
