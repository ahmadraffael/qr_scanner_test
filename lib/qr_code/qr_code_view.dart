import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../home/home_controller.dart';

class QrCodeView extends StatefulWidget {
  final HomeController homeController;

  const QrCodeView({super.key, required this.homeController});

  @override
  State<QrCodeView> createState() => _QrCodeViewState();
}

class _QrCodeViewState extends State<QrCodeView> {
  bool _scanned = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scan QR')),
      body: MobileScanner(
        onDetect: (barcode) {
          if (_scanned) return;

          final String? code = barcode.barcodes.first.rawValue;
          if (code == null) return;

          _scanned = true;
          print('QR: $code');

          widget.homeController.redeem(code);

          Navigator.pop(context);
        },
      ),
    );
  }
}
