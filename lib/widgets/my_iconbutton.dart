import 'package:material_ui/material_ui.dart';

class MyIconbutton extends StatelessWidget {
  const MyIconbutton({
    super.key,
    required this.isFirst,
    required this.fn,
  });

  final bool isFirst;
  final ValueChanged<bool> fn;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.blue[50],
        boxShadow: [
          BoxShadow(
            color: Colors.green.withValues(alpha: 0.3),
            blurRadius: 8,
            spreadRadius: 1,
          ),
        ],
      ),
      child: IconButton(
        onPressed: () => fn(isFirst),
        icon: Icon(Icons.check, color: Colors.blue, size: 40),
      ),
    );
  }
}
