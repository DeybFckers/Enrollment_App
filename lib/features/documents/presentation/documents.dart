import 'dart:convert';
import 'dart:typed_data';
import 'package:enrollment_app/core/theme/input_style.dart';
import 'package:enrollment_app/features/documents/presentation/buildstepindicator.dart';
import 'package:enrollment_app/features/documents/presentation/congrats.dart';
import 'package:enrollment_app/features/documents/utils/helper/helper.dart';
import 'package:enrollment_app/features/students/data/Repository/studentrepositroy.dart';
import 'package:enrollment_app/features/students/presentation/students.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DocumentScreen extends StatefulWidget {
  final String first;
  final String last;
  final String? middle;
  final String? suffix;
  final DateTime birthDate;
  final String gender;
  final String gradelevel;
  final String type;
  final String? previous;
  final String lrn;
  final String address;
  final String contact;
  final String email;


  const DocumentScreen({
    super.key,
    required this.first,
    required this.last,
    required this.middle,
    required this.suffix,
    required this.birthDate,
    required this.gender,
    required this.gradelevel,
    required this.type,
    required this.previous,
    required this.lrn,
    required this.address,
    required this.contact,
    required this.email,
  });

  @override
  State<DocumentScreen> createState() => _DocumentScreenState();
}

class _DocumentScreenState extends State<DocumentScreen> {
  final formKey = GlobalKey<FormState>();
  final psaController = TextEditingController();
  final reportCardController = TextEditingController();
  final idPictureController = TextEditingController();

  PlatformFile? pickedFile; 
  Uint8List? psaBytes; 
  Uint8List? reportCardBytes; 
  Uint8List? idpictureBytes;



  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    return Scaffold(
      body: Stack(
        children: [
          Center(
            child: FractionallySizedBox(
              widthFactor: 1, 
              child: Image.asset('assets/images/schoolLogo.jpg', fit: BoxFit.contain),
            ),
          ),
          Positioned.fill(
            child: Container(color: Colors.white.withOpacity(0.60)),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Documents Requirements",
                        style: TextStyle(
                          color: Color.fromARGB(255, 206, 104, 115),
                          fontWeight: FontWeight.bold,
                          fontSize: screenSize.height * 0.03,
                        ),
                      ),
                      SizedBox(height: 20),
                      Text("Philippine Statistics Authority",
                        style: TextStyle(
                          color: Color.fromARGB(255, 206, 104, 115),
                          fontWeight: FontWeight.bold,
                          fontSize: screenSize.height * 0.02,
                        ),
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: psaController,
                              decoration: customInputDecoration("PSA", Icons.article),
                              readOnly: true,
                            ),
                          ),
                          SizedBox(width: 5),
                          ElevatedButton(
                            onPressed: () async {
                              pickedFile = await FileHelper.pickFile();
                              if (pickedFile != null) {
                                psaBytes = await FileHelper.resizeImage(pickedFile!);
                                setState(() {
                                  psaController.text = pickedFile!.name;
                                });
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.black,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8)
                              )
                            ),
                            child: Text('Upload',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          )
                        ],
                      ),
                      SizedBox(height: 10),
                      Container(
                        width: screenSize.width * 1,
                        height: screenSize.height * 0.3,
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.transparent,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.black,
                            width: 2,
                          )
                        ),
                        child: psaBytes != null
                          ? Image.memory(psaBytes!, fit: BoxFit.cover)
                          : Center(child: Text("No image selected")),
                      ),
                      SizedBox(height: 10),
                      Text("Report Card",
                        style: TextStyle(
                          color: Color.fromARGB(255, 206, 104, 115),
                          fontWeight: FontWeight.bold,
                          fontSize: screenSize.height * 0.02,
                        ),
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: reportCardController,
                              decoration: customInputDecoration("Report Card", Icons.article),
                              readOnly: true,
                            ),
                          ),
                          SizedBox(width: 5),
                          ElevatedButton(
                            onPressed: () async {
                             pickedFile = await FileHelper.pickFile();
                              if (pickedFile != null) {
                                reportCardBytes = await FileHelper.resizeImage(pickedFile!);
                                setState(() {
                                  reportCardController.text = pickedFile!.name;
                                });
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.black,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8)
                              )
                            ),
                            child: Text('Upload',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: screenSize.height * 0.02,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          )
                        ],
                      ),
                      SizedBox(height: 10),
                      Container(
                        width: screenSize.width * 1,
                        height: screenSize.height * 0.3,
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.transparent,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.black,
                            width: 2,
                          )
                        ),
                        child: reportCardBytes != null
                          ? Image.memory(reportCardBytes!, fit: BoxFit.cover)
                          : Center(child: Text("No image selected")),
                      ),
                      SizedBox(height: 10),
                      Text("ID Picture",
                        style: TextStyle(
                          color: Color.fromARGB(255, 206, 104, 115),
                          fontWeight: FontWeight.bold,
                          fontSize: screenSize.height * 0.02,
                        ),
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: idPictureController,
                              decoration: customInputDecoration("ID Picture", Icons.article),
                              readOnly: true,
                            ),
                          ),
                          SizedBox(width: 5),
                          ElevatedButton(
                            onPressed: () async {
                             pickedFile = await FileHelper.pickFile();
                              if (pickedFile != null) {
                                idpictureBytes = await FileHelper.resizeImage(pickedFile!);
                                setState(() {
                                  idPictureController.text = pickedFile!.name;
                                });
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.black,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8)
                              )
                            ),
                            child: Text('Upload',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: screenSize.height * 0.02,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          )
                        ],
                      ),
                      SizedBox(height: 10),
                      Container(
                        width: screenSize.width * 1,
                        height: screenSize.height * 0.3,
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.transparent,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.black,
                            width: 2,
                          )
                        ),
                        child: idpictureBytes != null
                          ? Image.memory(idpictureBytes!, fit: BoxFit.cover)
                          : Center(child: Text("No image selected")),
                      ),
                      SizedBox(height: 10),
                      buildStepIndicator(
                        psaBytes: psaBytes, 
                        reportCardBytes: reportCardBytes,
                        idPictureBytes : idpictureBytes,
                      ),
                      Row(
                        children: [
                          Align(
                            alignment: Alignment.bottomLeft,
                            child: TextButton(
                              onPressed: (){
                                Get.back();
                              }, 
                              child: Text("BACK",
                                style: TextStyle(
                                  color: Colors.grey[400],
                                  fontWeight: FontWeight.bold
                                ),
                              )
                            ),
                          ),
                          Expanded(
                            child: Align(
                              alignment: Alignment.bottomRight,
                              child: ElevatedButton(
                                onPressed: () async {
                            
                                if (psaController.text.isEmpty) {
                                  Get.snackbar(
                                    "Error",
                                    "Please Upload a PSA file",
                                    snackPosition: SnackPosition.BOTTOM,
                                    backgroundColor: Colors.red,
                                    colorText: Colors.white,
                                  );
                                  return;
                                }

                                if (reportCardController.text.isEmpty) {
                                  Get.snackbar(
                                    "Error",
                                    "Please Upload a report card",
                                    snackPosition: SnackPosition.BOTTOM,
                                    backgroundColor: Colors.red,
                                    colorText: Colors.white,
                                  );
                                  return;
                                }

                                if (idPictureController.text.isEmpty) {
                                  Get.snackbar(
                                    "Error",
                                    "Please Upload an ID picture",
                                    snackPosition: SnackPosition.BOTTOM,
                                    backgroundColor: Colors.red,
                                    colorText: Colors.white,
                                  );
                                  return;
                                }

                                Get.dialog(
                                  Center(
                                    child: CircularProgressIndicator(
                                      color: Color.fromARGB(255, 206, 104, 115),
                                    ),
                                  ),
                                  barrierDismissible: false,
                                );

                                try {
                                  final psaBase64 = base64Encode(psaBytes!);
                                  final reportCardBase64 = base64Encode(reportCardBytes!);
                                  final idPictureBase64 = base64Encode(idpictureBytes!);

                                  final studentData = {
                                    'first': widget.first,
                                    'last': widget.last,
                                    'middle': widget.middle ?? '',
                                    'suffix': widget.suffix ?? '',
                                    'birthDate': widget.birthDate.toIso8601String().split('T')[0], // YYYY-MM-DD
                                    'gender': widget.gender,
                                    'gradelevel': widget.gradelevel,
                                    'type': widget.type,
                                    'previous': widget.previous ?? '',
                                    'lrn': widget.lrn,
                                    'address': widget.address,
                                    'contact': widget.contact,
                                    'email': widget.email,
                                  };

                                  final result = await StudentRepository.registerStudent(
                                    studentData: studentData,
                                    psaBase64: psaBase64,
                                    reportCardBase64: reportCardBase64,
                                    idPictureBase64: idPictureBase64,
                                  );
                                 
                                  Get.off(() => CongratsScreen());
                                } catch (e) {

                                  Get.snackbar(
                                    "Error",
                                    "Failed to register student: $e",
                                    snackPosition: SnackPosition.BOTTOM,
                                    backgroundColor: Colors.red,
                                    colorText: Colors.white,
                                    duration: Duration(seconds: 5),
                                  );
                                }
                                },
                                child: Text("SUBMIT",
                                  style: TextStyle(
                                    color: Colors.black
                                  ),
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Color.fromARGB(204, 206, 104, 115)
                                ),
                              )
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      )
    );
  }
}