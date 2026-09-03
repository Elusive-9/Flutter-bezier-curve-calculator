import 'package:flutter/material.dart';

class PointTextField extends StatefulWidget {
  final String hint;
  final Color color;
  final void Function(double) onChanged;

  const PointTextField({
    super.key,
    required this.hint,
    required this.color,
    required this.onChanged,
  });

  @override
  State<PointTextField> createState() => _PointTextFieldState();
}

class _PointTextFieldState extends State<PointTextField> {
  final TextEditingController controller = TextEditingController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      textAlign: TextAlign.center,
      keyboardType: const TextInputType.numberWithOptions(
        decimal: true,
        signed: true,
      ),
      decoration: InputDecoration(
        hintText: widget.hint,
        hintStyle: const TextStyle(
          color: Colors.black,
          fontSize: 16,
          fontFamily: 'JetBrainsMono',
        ),
        border: const OutlineInputBorder(),
        isDense: true,
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: widget.color,
            width: 1,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: widget.color,
            width: 2,
          ),
        ),
      ),
      onSubmitted: (value) {
        final number = double.tryParse(value);

        if (number != null) {
          widget.onChanged(number);
          controller.clear();
        }
      },
    );
  }
}