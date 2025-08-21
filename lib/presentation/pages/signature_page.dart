import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:signature/signature.dart';

class SignaturePage extends StatefulWidget {
  const SignaturePage({super.key});

  @override
  State<SignaturePage> createState() => _SignaturePageState();
}

class _SignaturePageState extends State<SignaturePage> {
  final SignatureController _controller = SignatureController(
    penStrokeWidth: 3,
    penColor: Colors.black,
    exportBackgroundColor: Colors.white,
  );

  Uint8List? _signatureImage;

  Future<void> _saveSignature() async {
    if (_controller.isNotEmpty) {
      final Uint8List? data = await _controller.toPngBytes();
      setState(() {
        _signatureImage = data;
      });
    }
  }

  void _clearSignature() {
    _controller.clear();
    setState(() {
      _signatureImage = null;
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const Text("Silakan tanda tangan di bawah ini:"),
          const SizedBox(height: 16),
          Container(
            height: 200,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
            ),
            child: Signature(controller: _controller, backgroundColor: Colors.white),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: _saveSignature,
                child: const Text("Simpan"),
              ),
              ElevatedButton(
                onPressed: _clearSignature,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                child: const Text("Bersihkan"),
              ),
            ],
          ),
          const SizedBox(height: 24),
          if (_signatureImage != null) ...[
            const Text("Hasil tanda tangan:"),
            const SizedBox(height: 10),
            Image.memory(_signatureImage!, height: 150),
          ]
        ],
      ),
    );
  }
}
