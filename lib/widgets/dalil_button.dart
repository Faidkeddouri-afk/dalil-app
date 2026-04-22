import 'package:flutter/material.dart';
import '../core/constants/colors.dart';
import '../core/constants/dimensions.dart';

class DalilButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool _isSecondary;
  final Widget? icon;

  const DalilButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.icon,
  }) : _isSecondary = false;

  const DalilButton.secondary({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.icon,
  }) : _isSecondary = true;

  Widget _child() {
    if (isLoading) {
      return const SizedBox(
        width: 20,
        height: 20,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(kTx1),
        ),
      );
    }
    if (icon != null) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [icon!, const SizedBox(width: kPad8), Text(label)],
      );
    }
    return Text(label);
  }

  @override
  Widget build(BuildContext context) {
    if (_isSecondary) {
      return OutlinedButton(
        onPressed: isLoading ? null : onPressed,
        child: _child(),
      );
    }
    return ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      child: _child(),
    );
  }
}
