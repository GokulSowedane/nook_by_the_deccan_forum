import 'package:flutter/material.dart';

import '../../../../core/constants/colors.dart';

class ExpandableTextWidget extends StatefulWidget {
  final String text;
  final int trimLines;
  final double fontSize;

  const ExpandableTextWidget({
    super.key,
    required this.text,
    this.trimLines = 10,
    this.fontSize = 15,
  });

  @override
  State<ExpandableTextWidget> createState() => _ExpandableTextWidgetState();
}

class _ExpandableTextWidgetState extends State<ExpandableTextWidget> {
  bool _isExpanded = false;
  bool _showReadMore = false;

  @override
  Widget build(BuildContext context) {
    final textSpan = TextSpan(
      text: widget.text,
      style: TextStyle(fontSize: widget.fontSize, color: Colors.black),
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final textPainter = TextPainter(
          text: textSpan,
          maxLines: widget.trimLines,
          textDirection: TextDirection.ltr,
        )..layout(maxWidth: constraints.maxWidth);

        _showReadMore = textPainter.didExceedMaxLines;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.text,
              maxLines: _isExpanded ? null : widget.trimLines,
              overflow: TextOverflow.fade,
              style: TextStyle(fontSize: widget.fontSize),
            ),
            if (_showReadMore)
              GestureDetector(
                onTap: () {
                  setState(() {
                    _isExpanded = !_isExpanded;
                  });
                },
                child: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    _isExpanded ? 'Read less' : 'Read more...',
                    style: TextStyle(
                      color: ColorConstant.nookBlue,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
