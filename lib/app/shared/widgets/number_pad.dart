import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';

class NumberPad extends StatelessWidget {
  final Function(String) onNumberTap;
  final VoidCallback onBackspace;
  final bool showDecimal;
  final Color? buttonColor;
  final Color? textColor;
  final double? buttonSize;

  const NumberPad({
    Key? key,
    required this.onNumberTap,
    required this.onBackspace,
    this.showDecimal = true,
    this.buttonColor,
    this.textColor,
    this.buttonSize,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final size = buttonSize ?? 80.0;
    
    return Column(
      children: [
        // Row 1: 1, 2, 3
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildNumberButton('1', size),
            _buildNumberButton('2', size),
            _buildNumberButton('3', size),
          ],
        ),
        const SizedBox(height: AppDimensions.paddingL),
        
        // Row 2: 4, 5, 6
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildNumberButton('4', size),
            _buildNumberButton('5', size),
            _buildNumberButton('6', size),
          ],
        ),
        const SizedBox(height: AppDimensions.paddingL),
        
        // Row 3: 7, 8, 9
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildNumberButton('7', size),
            _buildNumberButton('8', size),
            _buildNumberButton('9', size),
          ],
        ),
        const SizedBox(height: AppDimensions.paddingL),
        
        // Row 4: ., 0, backspace
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            showDecimal 
                ? _buildNumberButton('.', size)
                : _buildEmptyButton(size),
            _buildNumberButton('0', size),
            _buildBackspaceButton(size),
          ],
        ),
      ],
    );
  }

  Widget _buildNumberButton(String number, double size) {
    return GestureDetector(
      onTap: () => onNumberTap(number),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: buttonColor ?? Colors.transparent,
          shape: BoxShape.circle,
          border: buttonColor != null 
              ? null 
              : Border.all(color: AppColors.border, width: 1),
        ),
        child: Center(
          child: Text(
            number,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w500,
              color: textColor ?? AppColors.textPrimary,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBackspaceButton(double size) {
    return GestureDetector(
      onTap: onBackspace,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: buttonColor ?? Colors.transparent,
          shape: BoxShape.circle,
          border: buttonColor != null 
              ? null 
              : Border.all(color: AppColors.border, width: 1),
        ),
        child: Center(
          child: Icon(
            Icons.backspace_outlined,
            size: 24,
            color: textColor ?? AppColors.textPrimary,
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyButton(double size) {
    return SizedBox(
      width: size,
      height: size,
    );
  }
}

class PinCodeInput extends StatelessWidget {
  final int length;
  final String value;
  final Color? activeColor;
  final Color? inactiveColor;
  final double? dotSize;
  final double? spacing;

  const PinCodeInput({
    Key? key,
    this.length = 4,
    required this.value,
    this.activeColor,
    this.inactiveColor,
    this.dotSize,
    this.spacing,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final size = dotSize ?? 16.0;
    final gap = spacing ?? 8.0;
    
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(length, (index) {
        final isActive = index < value.length;
        
        return Container(
          margin: EdgeInsets.symmetric(horizontal: gap),
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: isActive 
                ? (activeColor ?? AppColors.primary)
                : (inactiveColor ?? AppColors.border),
            shape: BoxShape.circle,
          ),
        );
      }),
    );
  }
}
