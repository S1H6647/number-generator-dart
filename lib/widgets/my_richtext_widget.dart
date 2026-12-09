import 'package:material_ui/material_ui.dart';

class MyRichtext extends StatelessWidget {
  const MyRichtext({
    super.key,
    required this.text,
    this.value = 0,
    this.isError = false,
  });

  final String text;
  final int value;
  final bool isError;

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        text: "$text: ",
        style: TextStyle(fontSize: 18, color: Colors.black, wordSpacing: 10),
        children: [
          TextSpan(
            text: "$value",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: (isError ? Colors.red : Colors.green),
            ),
          ),
        ],
      ),
    );
  }
}
