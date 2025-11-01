import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Image Picker',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Image Picker'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  
  File ? _selectedImage;
  
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        centerTitle: true,
        title: Text(widget.title,
        style: const TextStyle(fontWeight: FontWeight.bold,color: Colors.white)),
      ),
      body: Center(
          child: Column(
            children: [
              MaterialButton(
                color: Colors.blue,
                child: const Text(
                  "Pick Image from Gallery",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                onPressed: (){
                  _pickImageFromGallery();
                }
              ),
              MaterialButton(
                color: Colors.red,
                child: const Text(
                  "Pick Image from Camera",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                onPressed: (){
                  _pickImageFromCamera();
                }
              ),
              const SizedBox(height: 20),
              _selectedImage != null ? Image.file(_selectedImage!,width: MediaQuery.of(context).size.width,height: MediaQuery.of(context).size.height*0.70,) : const Text("Please Select an Image!"),
            ],
          ),
      ),
    );
  }
  Future _pickImageFromGallery()async{
    final returnedImage = await ImagePicker().pickImage(source: ImageSource.gallery);

    if(returnedImage == null)return;
    setState(() {
      _selectedImage = File(returnedImage.path);
    });
  }
    Future _pickImageFromCamera()async{
    final returnedImage = await ImagePicker().pickImage(source: ImageSource.camera);

    if(returnedImage == null)return;
    setState(() {
      _selectedImage = File(returnedImage.path);
    });
  }
}
