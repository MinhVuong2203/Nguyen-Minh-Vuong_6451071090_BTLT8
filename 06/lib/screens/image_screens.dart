import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:nguyen_minh_vuong_storage/controller/image_controller.dart';
import 'package:nguyen_minh_vuong_storage/data/models/image.dart';

class ImageScreens extends StatefulWidget {
  const ImageScreens({super.key});

  @override
  State<ImageScreens> createState() => _ImageScreensState();
}

class _ImageScreensState extends State<ImageScreens> {
  final ImageController controller = ImageController();

  List<ImageModel> images = [];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  // Load danh sách ảnh từ DB
  void loadData() async {
    final data = await controller.loadImages();
    setState(() {
      images = data;
    });
  }

  // Tạo ảnh giả + lưu file + lưu DB
  Future<void> addImage() async {
    final picker = ImagePicker();

    // mở gallery
    final pickedFile = await picker.pickImage(
      source: ImageSource.gallery,
    );

    if (pickedFile == null) return;

    // lưu đường dẫn vào DB
    await controller.addImage(pickedFile.path);

    // reload UI
    loadData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Image Offline"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(8),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
          ),
          itemCount: images.length,
          itemBuilder: (context, index) {
            return ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.file(
                File(images[index].path),
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Center(child: Icon(Icons.error));
                },
              ),
            );
          },
        ),
      ),

      // 🔥 NÚT THÊM ẢNH
      floatingActionButton: FloatingActionButton(
        onPressed: addImage,
        child: const Icon(Icons.add),
      ),
    );
  }
}