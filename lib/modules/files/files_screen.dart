import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:mr_mm/modules/files/files_list.dart';
import 'package:mr_mm/modules/home_screen.dart';
import 'package:mr_mm/shared/components.dart';
import 'package:mr_mm/shared/constant.dart';

class FilesScreen extends StatefulWidget {
  const FilesScreen({super.key});

  @override
  State<FilesScreen> createState() => _FilesScreenState();
}

class _FilesScreenState extends State<FilesScreen> {
  FilePickerResult? result;
  String? fileName;
  PlatformFile? pickedFile;
  File? fileToDisplay;
  bool isLoading = false;
  List<Map<String, dynamic>> filesList = [];

  @override
  void initState() {
    super.initState();
    loadFiles();
  }

  Future<void> loadFiles() async {
    setState(() {
      isLoading = true;
    });

    filesList = await getAllFiles();

    setState(() {
      isLoading = false;
    });
  }

  void pickFile() async {
    try {
      setState(() {
        isLoading = true;
      });
      result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'jpg', 'png'],
        allowMultiple: false,
      );
      if (result != null) {
        fileName = result!.files.first.name;
        pickedFile = result!.files.first;
        fileToDisplay = File(pickedFile!.path.toString());
        print('File name = $fileName');

        await uploadFileToFirebase();
      }
    } catch (error) {
      print(error);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error picking file: $error')),
      );
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> uploadFileToFirebase() async {
    if (pickedFile == null) return;

    try {
      setState(() {
        isLoading = true;
      });

      final storageRef = FirebaseStorage.instance
          .ref()
          .child('files/$uId/${pickedFile!.name}'); // Include uId in the path

      await storageRef.putFile(File(pickedFile!.path!));

      String downloadUrl = await storageRef.getDownloadURL();

      // Use a subcollection for files
      await FirebaseFirestore.instance
          .collection('files')
          .doc(uId)
          .collection('userFiles') // Subcollection for user's files
          .add({
        'name': pickedFile!.name,
        'url': downloadUrl,
        'uploadedAt': Timestamp.now(),
      });

      print('File uploaded successfully: $downloadUrl');
      loadFiles();
    } catch (e) {
      print('Failed to upload file: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to upload file: $e')),
      );
    } finally {
      showToast(text: 'Added successfully!', state: ToastStates.SUCCESS);
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<List<Map<String, dynamic>>> getAllFiles() async {
    filesList.clear();
    try {
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection('files')
          .doc(uId)
          .collection('userFiles') // Access the subcollection
          .get();

      return querySnapshot.docs
          .map((doc) => doc.data() as Map<String, dynamic>)
          .toList();
    } catch (e) {
      print('Failed to get files: $e');
      return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'Files',
      onBack: () => navigateAndFinish(context, const HomeScreen()),
      floatingActionButton: AddButton(
        tooltip: 'Add',
        loading: isLoading,
        onPressed: pickFile,
      ),
      body: isLoading
          ? const LoadingMessage()
          : filesList.isEmpty
              ? const EmptyMessage(
                  icon: Icons.folder_outlined,
                  title: 'No files found',
                  hint: 'Add a PDF, JPG or PNG to open it from here.',
                )
              : FilesList(files: filesList),
    );
  }
}
