import 'package:colors/models/html_color.dart';
import 'package:flutter/material.dart';

class ColorDetails extends StatelessWidget {
  const ColorDetails({
    super.key,
    required this.circleColor,
    required this.textColor,
    required Offset? tapPosition,
    required this.showDetails,
  }) : _tapPosition = tapPosition;

  final HtmlColor? circleColor;
  final Color textColor;
  final Offset? _tapPosition;
  final bool showDetails;
  
  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: showDetails ? 1.0 : 0.0,
      duration: const Duration(milliseconds: 300),
      child: Center(
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 0, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '${circleColor?.name}',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: textColor,
                    ),
                  ),
                  Padding(padding: const EdgeInsets.only(top: 10)),
                  Text(
                    '${circleColor?.rgb}',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w300,
                      color: textColor.withOpacity(0.8),
                    ),
                  ),
                  Text(
                    'Tap Position: ${_tapPosition != null ? '(${_tapPosition!.dx.toStringAsFixed(2)}, ${_tapPosition!.dy.toStringAsFixed(2)})' : 'N/A'}',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w300,
                      color: textColor.withOpacity(0.5),
                    ),
                  ),
                  Text(
                    '${circleColor?.hex}',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w300,
                      color: textColor,
                    ),
                  ),
                  Padding(padding: const EdgeInsets.only(top: 10)),
                  Text(
                    'Tap anywhere to change the color',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w300,
                      color: textColor.withOpacity(0.5),
                    ),
                  ),
                  Padding(padding: const EdgeInsets.only(top: 10)),
                  Text(
                    'Go to settings',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: textColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
