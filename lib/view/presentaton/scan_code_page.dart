import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:qr_code_genarator_app/view/presentaton/genearte_code_page.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/services.dart'; // clipboard

class ScanCodePage extends StatefulWidget {
  const ScanCodePage({super.key});

  @override
  State<ScanCodePage> createState() => _ScanCodePageState();
}

class _ScanCodePageState extends State<ScanCodePage> {
  final MobileScannerController controller = MobileScannerController(
    detectionSpeed: DetectionSpeed.noDuplicates,
    returnImage: true,
  );

  bool _resultShown = false; // prevent multiple results

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      Get.snackbar("Error", "Could not launch $url");
    }
  }

  void _showResultScreen(String? code, Uint8List? image) {
    if (_resultShown) return;
    _resultShown = true;

    controller.stop();

    Get.to(() => ResultScreen(
      code: code,
      image: image,
      onScanAgain: () {
        controller.start();
        _resultShown = false;
      },
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Scan QR Code'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () => Get.to(() => const GenearteCodePage()),
            icon: const Icon(Icons.qr_code, size: 26),
          ),
          const SizedBox(width: 11),
        ],
      ),
      body: Stack(
        children: [
          MobileScanner(
            controller: controller,
            onDetect: (capture) {
              final List<Barcode> barcodes = capture.barcodes;
              final Uint8List? image = capture.image;

              for (final barcode in barcodes) {
                debugPrint('✅ Barcode found: ${barcode.rawValue}');
                _showResultScreen(barcode.rawValue, image);
              }
            },
          ),
          Center(
            child: Container(
              width: 270,
              height: 270,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.teal, width: 4),
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Custom result screen
class ResultScreen extends StatelessWidget {
  final String? code;
  final Uint8List? image;
  final VoidCallback onScanAgain;

  const ResultScreen({
    super.key,
    required this.code,
    required this.image,
    required this.onScanAgain,
  });

  bool get isLink =>
      code != null &&
          (code!.startsWith("http://") || code!.startsWith("https://"));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Scan Result"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            onScanAgain();
            Get.back();
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (image != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.memory(image!, height: 200),
              ),
            const SizedBox(height: 20),
            SelectableText(
              code ?? "No data found",
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.teal,
              ),
            ),
            const SizedBox(height: 30),
            if (isLink)
              ElevatedButton.icon(
                onPressed: () => launchUrl(Uri.parse(code!),
                    mode: LaunchMode.externalApplication),
                icon: const Icon(Icons.open_in_browser),
                label: const Text("Open Link"),
              ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: () {
                if (code != null) {
                  Clipboard.setData(ClipboardData(text: 'code'));
                  Get.snackbar("Copied", "QR Code copied to clipboard");
                }
              },
              icon: const Icon(Icons.copy),
              label: const Text("Copy"),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: () {
                onScanAgain();
                Get.back();
              },
              icon: const Icon(Icons.qr_code_scanner),
              label: const Text("Scan Again"),
            ),
          ],
        ),
      ),
    );
  }
}
