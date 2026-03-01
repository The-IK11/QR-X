import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pretty_qr_code/pretty_qr_code.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class GenearteCodePage extends StatefulWidget {
  const GenearteCodePage({super.key});

  @override
  State<GenearteCodePage> createState() => _GenearteCodePageState();
}

class _GenearteCodePageState extends State<GenearteCodePage> {
  // qrImage will be created when user types text
  QrImage? qrImage;

  String qrData = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Generate QR Code'),
        titleTextStyle: GoogleFonts.lato(
            fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF00BFA5), Color(0xFF1DE9B6)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                "Enter text to generate QR Code",
                style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 6,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: TextFormField(
                    onChanged: (value) {
                      setState(() {
                        qrData = value;
                        if (qrData.isNotEmpty) {
                          // build a QrCode with a specific version/error level when needed
                          final qrCode = QrCode(
                            8,
                            QrErrorCorrectLevel.H,
                          )..addData(qrData);

                          qrImage = QrImage(qrCode);
                        } else {
                          qrImage = null;
                        }
                      });
                    },
                    decoration: InputDecoration(
                      hintText: 'Type your QR data here',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide:
                        const BorderSide(color: Colors.teal, width: 2),
                      ),
                      prefixIcon: const Icon(Icons.qr_code, color: Colors.teal),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              if (qrData.isNotEmpty && qrImage != null)
                Column(
                  children: [
                    Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 8,
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                          //                       child: PrettyQr(
                          // data: qrData,
                          // size: 200,
                          // roundEdges: true,
                          // errorCorrectLevel: QrErrorCorrectLevel.M,
                          // typeNumber: null,
                          // elementColor: Colors.teal,

                        child: PrettyQrView(
                          qrImage: qrImage!,
                          decoration: const PrettyQrDecoration(),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton.icon(
                          onPressed: () {
                            Clipboard.setData(ClipboardData(text: qrData));
                            Get.snackbar("Copied", "QR data copied!");
                          },
                          icon: const Icon(Icons.copy),
                          label: Text("Copy",selectionColor: Colors.white,
                          style: GoogleFonts.lato(fontSize: 16,color: Colors.white, fontWeight: FontWeight.bold)),
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.teal),
                        ),
                        const SizedBox(width: 16),
                        ElevatedButton.icon(
                          onPressed: () {
                            // share functionality later (Share package)
                          },
                          icon: const Icon(Icons.share,color: Colors.white,),
                          label:  Text("Share",
                          
                                                    style: GoogleFonts.lato(fontSize: 16,color: Colors.white, fontWeight: FontWeight.bold),
),
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.teal.shade700),
                        ),
                      ],
                    ),
                  ],
                ),
              if (qrData.isEmpty)
                const Padding(
                  padding: EdgeInsets.only(top: 40),
                  child: Text(
                    "Your QR Code will appear here as you type",
                    style: TextStyle(color: Colors.white70, fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
