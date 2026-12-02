import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Labeled, green-outlined text field used on login, signup and profile.
/// Set [isPassword] for a field with a show/hide toggle.
class GreenTextField extends StatefulWidget {
  final String label;
  final TextEditingController controller;
  final bool isPassword;
  final bool showEditIcon;
  final double labelSize;
  final String? Function(String?)? validator;
  final TextInputAction? textInputAction;
  final void Function(String)? onSubmitted;

  const GreenTextField({
    super.key,
    required this.label,
    required this.controller,
    this.isPassword = false,
    this.showEditIcon = false,
    this.labelSize = 22,
    this.validator,
    this.textInputAction,
    this.onSubmitted,
  });

  @override
  State<GreenTextField> createState() => _GreenTextFieldState();
}

class _GreenTextFieldState extends State<GreenTextField> {
  bool _obscure = true;

  OutlineInputBorder _border(Color color) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(8),
    borderSide: BorderSide(color: color, width: 2),
  );

  @override
  Widget build(BuildContext context) {
    final obscured = widget.isPassword && _obscure;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: TextStyle(color: AppColors.green, fontSize: widget.labelSize),
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: widget.controller,
          obscureText: obscured,
          validator: widget.validator,
          textInputAction: widget.textInputAction,
          onFieldSubmitted: widget.onSubmitted,
          autocorrect: !widget.isPassword,
          enableSuggestions: !widget.isPassword,
          cursorColor: AppColors.green,
          style: const TextStyle(color: AppColors.green, fontSize: 16),
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(
              vertical: 14,
              horizontal: 12,
            ),
            errorStyle: const TextStyle(color: AppColors.error),
            prefixIcon: widget.showEditIcon
                ? Padding(
                    padding: const EdgeInsets.all(10),
                    child: Image.asset('assets/images/profile_edit_icon.png'),
                  )
                : null,
            suffixIcon: widget.isPassword
                ? IconButton(
                    tooltip: obscured ? 'Show password' : 'Hide password',
                    onPressed: () => setState(() => _obscure = !_obscure),
                    icon: Image.asset(
                      obscured
                          ? 'assets/images/eye_close_icon.png'
                          : 'assets/images/eye_open_icon.png',
                      width: 24,
                      height: 24,
                      fit: BoxFit.contain,
                    ),
                  )
                : null,
            border: _border(AppColors.green),
            enabledBorder: _border(AppColors.green),
            focusedBorder: _border(AppColors.green),
            errorBorder: _border(AppColors.error),
            focusedErrorBorder: _border(AppColors.error),
          ),
        ),
      ],
    );
  }
}
