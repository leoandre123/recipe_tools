import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class BarcodeScanner extends StatelessWidget {
  final void Function(String? result)? onDone;

  const BarcodeScanner({super.key, this.onDone});

  @override
  Widget build(BuildContext context) {
    final key = GlobalKey();

    return Stack(
      children: [
        MobileScanner(
          onDetect: (barcodes) {
            onDone?.call(barcodes.barcodes.first.rawValue);
            //Navigator.of(context).pop(barcodes.barcodes.first.rawValue);
          },
        ),
        Positioned.fill(
          key: key,
          child: CustomPaint(
            painter: _HolePainter(
              holeRect: Rect.fromLTRB(2, 2, 200, 200),
              holeRadius: 2,
              overlayColor: Color.fromARGB(100, 0, 0, 0),
            ),
          ),
        ),
        Positioned(
          top: 10,
          left: 10,
          child: FloatingActionButton(
            shape: CircleBorder(),
            onPressed: () {
              onDone?.call(null);
              //Navigator.of(context).pop();
            },
            child: Icon(Icons.arrow_back),
          ),
        ),
      ],
    );
  }
}

class _HolePainter extends CustomPainter {
  _HolePainter({
    required this.holeRect,
    required this.holeRadius,
    required this.overlayColor,
  });

  final Rect holeRect;
  final double holeRadius;
  final Color overlayColor;

  @override
  void paint(Canvas canvas, Size size) {
    final bounds = Offset.zero & size;

    // IMPORTANT: draw into a layer so BlendMode.clear actually clears pixels
    canvas.saveLayer(bounds, Paint());

    // 1) dim overlay
    canvas.drawRect(bounds, Paint()..color = overlayColor);

    // 2) punch the hole

    final rect = Rect.fromCenter(
      center: bounds.center,
      width: bounds.width * 0.7,
      height: bounds.width * 0.35,
    );

    final hole = RRect.fromRectXY(rect, 5, 5);
    canvas.drawRRect(hole, Paint()..blendMode = BlendMode.clear);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _HolePainter oldDelegate) {
    return oldDelegate.holeRect != holeRect ||
        oldDelegate.holeRadius != holeRadius ||
        oldDelegate.overlayColor != overlayColor;
  }
}
