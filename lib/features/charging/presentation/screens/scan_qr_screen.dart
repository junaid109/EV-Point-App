import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../../../../core/constants/app_colors.dart';
import 'session_details_screen.dart';

class ScanQrScreen extends StatefulWidget {
  const ScanQrScreen({super.key});

  @override
  State<ScanQrScreen> createState() => _ScanQrScreenState();
}

class _ScanQrScreenState extends State<ScanQrScreen> {
  final MobileScannerController controller = MobileScannerController();
  bool _isScanned = false;

  void _onDetect(BarcodeCapture capture) {
    if (_isScanned) return;
    setState(() => _isScanned = true);
    
    // Process the QR code
    _navigateToSession();
  }

  void _navigateToSession() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const SessionDetailsScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text('Scan QR Code'),
        leading: BackButton(
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Stack(
        children: [
          MobileScanner(
            controller: controller,
            onDetect: _onDetect,
            errorBuilder: (context, error, child) {
              return Container(
                color: Colors.black,
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.error, color: AppColors.error),
                      const SizedBox(height: 8),
                      Text(
                        'Camera Error: ${error.errorCode}',
                        style: const TextStyle(color: Colors.white),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: _navigateToSession,
                        child: const Text('Simulate Scan'),
                      )
                    ],
                  ),
                ),
              );
            },
          ),
          
          // Overlay
          Container(
            decoration: ShapeDecoration(
              shape: QrScannerOverlayShape(
                borderColor: AppColors.primary,
                borderRadius: 10,
                borderLength: 30,
                borderWidth: 10,
                cutOutSize: 300,
              ),
            ),
          ),
          
          // Hint Text
          const Positioned(
            bottom: 100,
            left: 0,
            right: 0,
            child: Text(
              'Align QR code within the frame',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w500,
                shadows: [
                    Shadow(blurRadius: 10, color: Colors.black, offset: Offset(0, 2)),
                ],
              ),
            ),
          ),

           // Dev Bypass (Visible for emulator)
          Positioned(
            bottom: 40,
            left: 0,
            right: 0,
            child: Center(
              child: TextButton(
                onPressed: _navigateToSession,
                style: TextButton.styleFrom(
                   backgroundColor: Colors.black54,
                   foregroundColor: Colors.white,
                ),
                child: const Text('Dev: Simulate Scan Sucsess'),
              ),
            ),
          )
        ],
      ),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}

// Custom Shape for Overlay (Simplistic version of commonly used scanner overlay)
class QrScannerOverlayShape extends ShapeBorder {
  final Color borderColor;
  final double borderWidth;
  final Color overlayColor;
  final double borderRadius;
  final double borderLength;
  final double cutOutSize;

  QrScannerOverlayShape({
    this.borderColor = Colors.red,
    this.borderWidth = 10.0,
    this.overlayColor = const Color.fromRGBO(0, 0, 0, 60),
    this.borderRadius = 0,
    this.borderLength = 40,
    this.cutOutSize = 250,
  });

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.zero;

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) {
    return Path()
      ..fillType = PathFillType.evenOdd
      ..addPath(getOuterPath(rect), Offset.zero);
  }

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) {
    Path _getRectPath(Rect rect, double width) {
      return Path()
        ..moveTo(rect.left + width, rect.top)
        ..lineTo(rect.left + width, rect.bottom)
        ..lineTo(rect.right - width, rect.bottom)
        ..lineTo(rect.right - width, rect.top)
        ..close();
    }

    return Path()
      ..fillType = PathFillType.evenOdd
      ..addRect(rect)
      ..addRect(
        Rect.fromCenter(
          center: rect.center,
          width: cutOutSize,
          height: cutOutSize,
        ),
      );
  }

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {
    final width = rect.width;
    final borderWidthSize = width / 2;
    final height = rect.height;
    final borderOffset = borderWidth / 2;
    final _cutOutSize = cutOutSize;
    final _radius = borderRadius;

    final backgroundPaint = Paint()
      ..color = const Color.fromRGBO(0, 0, 0, 0.5) // Overlay darkening
      ..style = PaintingStyle.fill;
    
    final borderPaint = Paint()
      ..color = borderColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = borderWidth;
      
    final boxRect = Rect.fromCenter(
          center: rect.center,
          width: _cutOutSize,
          height: _cutOutSize,
    );

    canvas.drawPath(
      Path.combine(
        PathOperation.difference, 
        Path()..addRect(rect), 
        Path()..addRRect(RRect.fromRectAndRadius(boxRect, Radius.circular(_radius)))
      ), 
      backgroundPaint
    );
    
    // Draw corners
    // (Simplified for brevity, usually we draw 4 corners)
    // For this context, a simple border rect is enough or standard scanner overlay package
    // But I'll draw a rect for now.
    canvas.drawRRect(RRect.fromRectAndRadius(boxRect, Radius.circular(_radius)), borderPaint);
  }
  
  @override
  ShapeBorder scale(double t) {
      return QrScannerOverlayShape(
        borderColor: borderColor,
        borderWidth: borderWidth * t,
        overlayColor: overlayColor,
      );
  }
}
