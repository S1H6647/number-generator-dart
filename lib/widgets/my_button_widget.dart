import 'package:material_ui/material_ui.dart';

class MyButton extends StatelessWidget {
  const MyButton({
    super.key,
    required this.height,
    required this.weight,
    this.borderWidth = 2,
    this.borderColor = Colors.indigo,
    this.borderRadius = 8,
    this.fillColor = const Color.fromARGB(255, 182, 222, 254),
    required this.text,
    this.onTap,
  });

  final double height;
  final double weight;
  final Color borderColor;
  final double borderWidth;
  final double borderRadius;
  final Color? fillColor;
  final String text;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.zero,
        backgroundColor: Colors.transparent,
        shadowColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
      child: Container(
        height: height,
        width: weight,
        alignment: .center,
        decoration: BoxDecoration(
          color: fillColor,
          border: Border.all(
            color: borderColor,
            width: borderWidth,
            style: BorderStyle.solid,
          ),
          borderRadius: .circular(borderRadius),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.15),
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Text(
          text,
          style: TextStyle(fontSize: 48),
        ),
      ),
    );
  }
}
