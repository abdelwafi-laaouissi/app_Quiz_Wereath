import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart'; // ✅ à la place de firebase_ml_vision

class CameraPage extends StatefulWidget {
  @override
  _CameraPageState createState() => _CameraPageState();
}

class _CameraPageState extends State<CameraPage> {
  File? imageFile;
  String scannedText = '';

  final ImagePicker _picker = ImagePicker();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Camera'),
        backgroundColor: Colors.deepOrange,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () => openDialog(context),
              child: Text('Pick Image'),
            ),
            if (scannedText.isNotEmpty)
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(scannedText),
              ),
            if (imageFile != null)
              Container(
                margin: const EdgeInsets.all(16),
                height: 400,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.deepOrange, width: 2),
                  borderRadius: BorderRadius.circular(10),
                  image: DecorationImage(
                    image: FileImage(imageFile!),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Future<void> openDialog(BuildContext context) async {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Choose Source'),
        actions: [
          TextButton(
            onPressed: () async {
              Navigator.of(context).pop();
              await pickAndCropImage(ImageSource.gallery);
            },
            child: Text('Gallery'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.of(context).pop();
              await pickAndCropImage(ImageSource.camera);
            },
            child: Text('Camera'),
          ),
        ],
      ),
    );
  }

  Future<void> pickAndCropImage(ImageSource source) async {
    final pickedFile = await _picker.pickImage(source: source);
    if (pickedFile == null) return;

    final cropped = await ImageCropper().cropImage(
      sourcePath: pickedFile.path,
    );

    if (cropped == null) return;

    final file = File(cropped.path);

    final inputImage = InputImage.fromFile(file);
    final textRecognizer = TextRecognizer();
    final RecognizedText recognizedText =
    await textRecognizer.processImage(inputImage);

    setState(() {
      imageFile = file;
      scannedText = recognizedText.text;
    });
  }
}