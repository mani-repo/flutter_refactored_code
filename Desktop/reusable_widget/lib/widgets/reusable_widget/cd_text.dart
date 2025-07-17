



import 'dart:async';

import 'package:flutter/material.dart';

class CDText extends StatefulWidget {
  CDText(
    this.fontSize,
    this.fontWeight, {
    super.key,
    required this.text,
    this.color,
    this.fontFamily,
    this.isUnderline = false,
    this.overflow = false,
    this.useOppositeColor = false,
    this.useTypewriter = false,
    this.speed = const Duration(milliseconds: 100),
  });

  final String text;
  final double fontSize;
  final int fontWeight;
  final Color? color;
  final String? fontFamily;
  final bool isUnderline;
  final bool overflow;
  final bool useOppositeColor;
  final bool useTypewriter;
  final Duration speed;

  @override
  State<CDText> createState() => _CDTextState();

  static FontWeight getFontWeight(int i) {
    switch (i) {
      case 1:
        return FontWeight.w100;
      case 2:
        return FontWeight.w200;
      case 3:
        return FontWeight.w300;
      case 4:
        return FontWeight.w400;
      case 5:
        return FontWeight.w500;
      case 6:
        return FontWeight.w600;
      case 7:
        return FontWeight.w700;
      case 8:
        return FontWeight.w800;
      case 9:
        return FontWeight.w900;
      default:
        return FontWeight.normal;
    }
  }
}

class _CDTextState extends State<CDText> {
  String _visibleText = '';
  int _charIndex = 0;
  Timer? _timer;


  @override
  void initState() {
    super.initState();
    _initText();
  }

  void _initText() {
    _charIndex = 0;
    _timer?.cancel();

    if (widget.useTypewriter) {
      _visibleText = '';
      _startTyping();
    } else {
      _visibleText = widget.text;
    }
  }

  @override
  void didUpdateWidget(covariant CDText oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.text != widget.text || oldWidget.useTypewriter != widget.useTypewriter) {
      _initText(); // Restart animation or update static text
    }
  }

  void _startTyping() {
    _timer = Timer.periodic(widget.speed, (timer) {
      if (_charIndex < widget.text.length) {
        setState(() {
          _visibleText += widget.text[_charIndex];
          _charIndex++;
        });
      } else {
        _timer?.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Color textColor = widget.color ?? Colors.black;

    // Splitting _visibleText into spans (handling ₹ symbol)
    List<InlineSpan> textSpans = [];
    RegExp regex = RegExp(r'(₹)');
    _visibleText.splitMapJoin(
      regex,
      onMatch: (m) {
        textSpans.add(TextSpan(
          text: m.group(0),
          style: TextStyle(
            fontSize: widget.fontSize,
            fontWeight: CDText.getFontWeight(widget.fontWeight),
            fontFamily: null,
            color: textColor,
            decoration: widget.isUnderline ? TextDecoration.underline : null,
          ),
        ));
        return '';
      },
      onNonMatch: (n) {
        textSpans.add(TextSpan(
          text: n,
          // style: GoogleFonts.montserrat(
          //   fontSize: widget.fontSize,
          //   fontWeight: CDText.getFontWeight(widget.fontWeight),
          //   color: textColor,
          //   decoration: widget.isUnderline ? TextDecoration.underline : null,
          // ),
        ));
        return '';
      },
    );

    return RichText(
      overflow: widget.overflow ? TextOverflow.ellipsis : TextOverflow.visible,
      maxLines: widget.overflow ? 1 : null,
      softWrap: widget.overflow ? true : false,
      text: TextSpan(children: textSpans),
    );
  }
}
