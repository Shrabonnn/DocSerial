import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// 6 boxes for a code (reset password, staff invitation).
/// Moves to the next box on type, back on delete.
///
///   OtpInput(onChanged: (code) => setState(() => _code = code), hasError: _codeError)
class OtpInput extends StatefulWidget {
  final int length;
  final ValueChanged<String> onChanged;
  final bool hasError;

  const OtpInput({super.key, this.length = 6, required this.onChanged, this.hasError = false});

  @override
  State<OtpInput> createState() => _OtpInputState();
}

class _OtpInputState extends State<OtpInput> {
  late final _controllers = List.generate(widget.length, (_) => TextEditingController());
  late final _focusNodes = List.generate(widget.length, (_) => FocusNode());

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  void _onChanged(int i, String value) {
    if (value.isNotEmpty && i < widget.length - 1) _focusNodes[i + 1].requestFocus();
    if (value.isEmpty && i > 0) _focusNodes[i - 1].requestFocus();
    setState(() {});
    widget.onChanged(_controllers.map((c) => c.text).join());
  }

  @override
  Widget build(BuildContext context) {
    final appColor = context.Appcolor;

    return Row(
      children: List.generate(widget.length, (i) {
        final filled = _controllers[i].text.isNotEmpty;
        final borderColor = widget.hasError
            ? appColor.error
            : (filled ? appColor.primary : appColor.line);
        final border = OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: borderColor, width: 1.5),
        );

        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(right: i == widget.length - 1 ? 0 : 8),
            child: SizedBox(
              height: 52,
              child: TextField(
                controller: _controllers[i],
                focusNode: _focusNodes[i],
                textAlign: TextAlign.center,
                keyboardType: TextInputType.number,
                maxLength: 1,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                onChanged: (v) => _onChanged(i, v),
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: widget.hasError ? appColor.error : appColor.textPrimary,
                ),
                decoration: InputDecoration(
                  counterText: '',
                  contentPadding: const EdgeInsets.symmetric(vertical: 14),
                  enabledBorder: border,
                  focusedBorder: border.copyWith(
                    borderSide: BorderSide(color: widget.hasError ? appColor.error : appColor.primary, width: 1.5),
                  ),
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
