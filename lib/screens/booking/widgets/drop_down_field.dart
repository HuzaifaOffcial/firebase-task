import 'package:flutter/material.dart';

class SelectDropdownField<T> extends StatefulWidget {
  const SelectDropdownField({
    Key? key,
    required this.items,
    required this.itemLabelBuilder,
    this.initialValue,
    this.hintText = 'Select',
    this.onChanged,
    this.height = 52,
    this.radius = 12,
    this.fillColor = Colors.white,
    this.textStyle,
    this.hintStyle,
    this.padding = const EdgeInsets.symmetric(horizontal: 16),
    this.shadow,
    this.icon,
  }) : super(key: key);

  final List<T> items;
  final String Function(T value) itemLabelBuilder;

  final T? initialValue;
  final String hintText;
  final ValueChanged<T>? onChanged;

  final double height;
  final double radius;
  final Color fillColor;
  final TextStyle? textStyle;
  final TextStyle? hintStyle;
  final EdgeInsets padding;
  final List<BoxShadow>? shadow;
  final Widget? icon;

  @override
  State<SelectDropdownField<T>> createState() => _SelectDropdownFieldState<T>();
}

class _SelectDropdownFieldState<T> extends State<SelectDropdownField<T>> {
  T? _selected;

  @override
  void initState() {
    super.initState();
    _selected = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    final boxShadow = widget.shadow ??
        [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ];

    return Container(
      height: widget.height,
      padding: widget.padding,
      decoration: BoxDecoration(
        color: widget.fillColor,
        borderRadius: BorderRadius.circular(widget.radius),
        boxShadow: widget.shadow,
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
          value: _selected,
          isExpanded: true,
          icon: widget.icon ??
              const Icon(Icons.keyboard_arrow_down_rounded, size: 20, color: Colors.black87),
          style: widget.textStyle ??
              const TextStyle(
                fontSize: 15.5,
                color: Colors.black87,
                fontWeight: FontWeight.w500,
              ),
          hint: Text(
            widget.hintText,
            style: widget.hintStyle ??
                const TextStyle(
                  fontSize: 15.5,
                  color: Color(0xFFB6B6B6), // subtle gray like the screenshot
                  fontWeight: FontWeight.w500,
                ),
          ),
          items: widget.items
              .map(
                (e) => DropdownMenuItem<T>(
              value: e,
              child: Text(widget.itemLabelBuilder(e)),
            ),
          )
              .toList(),
          onChanged: (value) {
            setState(() => _selected = value);
            if (value != null) widget.onChanged?.call(value);
          },
        ),
      ),
    );
  }
}