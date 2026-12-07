import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:flutter/material.dart';

/// Search box with a search icon. Shows a clear (x) button while there is text.
///
///   AppSearchField(controller: searchC, onChanged: (q) => setState(() {}))
///
///   // Not typable, just opens the search page:
///   AppSearchField(readOnly: true, onTap: () => openSearch())
class AppSearchField extends StatelessWidget {
  final String hint;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final bool readOnly;
  final bool autofocus;

  const AppSearchField({
    super.key,
    this.hint = 'Search doctor or specialty',
    this.controller,
    this.onChanged,
    this.onTap,
    this.readOnly = false,
    this.autofocus = false,
  });

  @override
  Widget build(BuildContext context) {
    final appColor = context.Appcolor;

    OutlineInputBorder border(Color c) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: c, width: 1.5),
        );

    return TextField(
      controller: controller,
      onChanged: onChanged,
      onTap: onTap,
      readOnly: readOnly,
      autofocus: autofocus,
      textInputAction: TextInputAction.search,
      style: TextStyle(color: appColor.textPrimary, fontSize: 14),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: appColor.textSecondary, fontSize: 14),
        contentPadding: const EdgeInsets.symmetric(vertical: 13),
        prefixIcon: Icon(Icons.search, size: 20, color: appColor.textSecondary),
        // Clear button only when there is text
        suffixIcon: controller == null
            ? null
            : ValueListenableBuilder<TextEditingValue>(
                valueListenable: controller!,
                builder: (context, value, _) => value.text.isEmpty
                    ? const SizedBox.shrink()
                    : IconButton(
                        icon: Icon(Icons.close, size: 18, color: appColor.textSecondary),
                        onPressed: () {
                          controller!.clear();
                          onChanged?.call('');
                        },
                      ),
              ),
        enabledBorder: border(appColor.line),
        focusedBorder: border(appColor.primary),
      ),
    );
  }
}
