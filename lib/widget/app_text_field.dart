import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:flutter/material.dart';

/// Text field with a label on top and a gray hint or red error below.
///
///   AppTextField(label: 'Email', hint: 'you@example.com', controller: emailC)
///   AppTextField(label: 'Password', controller: passC, isPassword: true, errorText: passError)
///
/// errorText != null → red border + red message.
class AppTextField extends StatefulWidget {
  final String? label;
  final String? hint; // placeholder inside the box
  final String? helperText; // gray text under the box
  final String? errorText; // red text under the box
  final TextEditingController? controller;
  final bool isPassword; // hides text + shows an eye button
  final TextInputType? keyboardType;
  final ValueChanged<String>? onChanged;

  // For picker fields (date, gender): readOnly + onTap
  final bool readOnly;
  final VoidCallback? onTap;
  final Widget? suffixIcon;

  const AppTextField({
    super.key,
    this.label,
    this.hint,
    this.helperText,
    this.errorText,
    this.controller,
    this.isPassword = false,
    this.keyboardType,
    this.onChanged,
    this.readOnly = false,
    this.onTap,
    this.suffixIcon,
  });

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  bool _hidden = true;

  @override
  Widget build(BuildContext context) {
    final appColor = context.Appcolor;
    final hasError = widget.errorText != null;

    final redBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: appColor.error, width: 1.5),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label != null) ...[
          AppText.label(widget.label!),
          const SizedBox(height: 6),
        ],

        TextField(
          controller: widget.controller,
          obscureText: widget.isPassword && _hidden,
          keyboardType: widget.keyboardType,
          onChanged: widget.onChanged,
          readOnly: widget.readOnly,
          onTap: widget.onTap,
          style: TextStyle(color: appColor.textPrimary, fontSize: 14),
          decoration: InputDecoration(
            hintText: widget.hint,
            // Red border when there is an error (otherwise the theme border is used)
            enabledBorder: hasError ? redBorder : null,
            focusedBorder: hasError ? redBorder : null,
            suffixIcon: widget.isPassword
                ? IconButton(
                    onPressed: () => setState(() => _hidden = !_hidden),
                    icon: Icon(
                      _hidden ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                      size: 20,
                      color: appColor.textSecondary,
                    ),
                  )
                : widget.suffixIcon,
          ),
        ),

        if (hasError) ...[
          const SizedBox(height: 5),
          AppText.small(widget.errorText!, color: appColor.error),
        ] else if (widget.helperText != null) ...[
          const SizedBox(height: 5),
          AppText.small(widget.helperText!),
        ],
      ],
    );
  }
}
