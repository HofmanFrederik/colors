import 'package:colors/Services/color_service.dart';
import 'package:colors/models/html_color.dart';
import 'package:colors/widgets/color_details.dart';
import 'package:flutter/material.dart';

class ColorScreen extends StatefulWidget {
  const ColorScreen({super.key});

  @override
  State<ColorScreen> createState() => _ColorScreenState();
}

class _ColorScreenState extends State<ColorScreen>
    with SingleTickerProviderStateMixin {
  late ColorService colorService;

  Animation<int>? _animation;
  bool _animating = false;
  HtmlColor? backgroundColor;
  HtmlColor? circleColor;
  Offset? _tapPosition;
  Duration? _duration;

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 10),
  );

  @override
  void initState() {
    super.initState();
    ColorService.fromFile('assets/colors.json').then((service) {
      setState(() {
        colorService = service;
        backgroundColor = colorService.getRandomColor();
      });
    });

    _animation = _controller.drive(Tween<int>(begin: 0, end: 500));
  }

  void _handleTap(TapDownDetails details) {
    setState(() {
      _tapPosition = details.globalPosition;
      _duration = Duration(
        milliseconds: (_calculateLargestFullScreenRadius().toInt() * 3).ceil(),
      );
    });
  }

  double _calculateLargestFullScreenRadius() {
    if (_tapPosition == null) return 0.0;

    final Size screenSize = MediaQuery.of(context).size;
    final double maxDistance = [
      (_tapPosition! - Offset.zero).distance, // top-left
      (_tapPosition! - Offset(screenSize.width, 0)).distance, // top-right
      (_tapPosition! - Offset(0, screenSize.height)).distance, // bottom-left
      (_tapPosition! - Offset(screenSize.width, screenSize.height))
          .distance, // bottom-right
    ].reduce((a, b) => a > b ? a : b);

    return maxDistance * 2;
  }

  @override
  Widget build(BuildContext context) {
    final HtmlColor? displayModel = circleColor ?? backgroundColor;

    final Color activeColor = displayModel != null
        ? Color(
            int.parse(displayModel.hex.substring(1), radix: 16) + 0xFF000000,
          )
        : Colors.white;

    final Color textColor = activeColor.computeLuminance() < 0.5
        ? Colors.white
        : Colors.black;

    return Scaffold(
      backgroundColor: backgroundColor != null
          ? Color(
              int.parse(backgroundColor!.hex.substring(1), radix: 16) +
                  0xFF000000,
            )
          : Colors.white,
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          setState(() {
            circleColor = colorService.getRandomColor();
            _animating = true;
          });
        },
        onTapDown: _handleTap,
        child: Stack(
          children: [
            Positioned(
              left: _tapPosition?.dx != null ? _tapPosition!.dx : null,
              top: _tapPosition?.dy != null ? _tapPosition!.dy : null,
              child: FractionalTranslation(
                translation: const Offset(-0.5, -0.5),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: circleColor != null
                        ? Color(
                            int.parse(
                                  circleColor!.hex.substring(1),
                                  radix: 16,
                                ) +
                                0xFF000000,
                          )
                        : Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: AnimatedSize(
                    duration: Duration(milliseconds: 300),
                    onEnd: () {
                      setState(() {
                        _duration = Duration.zero;
                        _animating = false;
                        backgroundColor = circleColor;
                      });
                    },
                    child: SizedBox.square(
                      dimension: _animating
                          ? _calculateLargestFullScreenRadius()
                          : 0,
                    ),
                  ),
                ),
              ),
            ),
            ColorDetails(
              circleColor: circleColor,
              textColor: textColor,
              tapPosition: _tapPosition,
              showDetails: !_animating,
            ),
          ],
        ),
      ),
    );
  }
}
