import 'package:enrollment_app/core/theme/input_style.dart';
import 'package:enrollment_app/features/documents/presentation/documents.dart';
import 'package:enrollment_app/features/students/data/Repository/studentrepositroy.dart';
import 'package:enrollment_app/features/students/utils/validator/student_validator.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class StudentScreen extends StatefulWidget {
  const StudentScreen({super.key});

  @override
  State<StudentScreen> createState() => _StudentScreenState();
}

class _StudentScreenState extends State<StudentScreen> {
  final formKey = GlobalKey<FormState>();
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final middleNameController = TextEditingController();
  final suffixNameController = TextEditingController();
  final gradeLevelController = TextEditingController();
  final addressController = TextEditingController();
  final contactController = TextEditingController();
  final emailController = TextEditingController();
  final gradeController = TextEditingController();
  final transfereeController = TextEditingController();
  final lrnController = TextEditingController();
  String? selectedStudentType;
  DateTime? selectedbirthDate;
  String? selectedGender;
  

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        children: [
          Center(
            child: FractionallySizedBox(
              widthFactor: 1, // responsive size across devices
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
                    Text("Student Information",
                      style: TextStyle(
                        color: Color.fromARGB(255, 206, 104, 115),
                        fontWeight: FontWeight.bold,
                        fontSize: screenSize.height * 0.03,
                      ),
                    ),
                    SizedBox(height: 20),
                    Text("Student Name",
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
                            controller: firstNameController,
                            decoration: customInputDecoration('First Name', Icons.person),
                            validator: StudentValidator.firstName,
                          ),
                        ),
                        SizedBox(width: 5),
                        Expanded(
                          child: TextFormField(
                            controller: lastNameController,
                            decoration: customInputDecoration('Last Name', Icons.person),
                            validator: StudentValidator.lastName,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: middleNameController,
                            decoration: customInputDecoration('Middle Name', Icons.person),
                            validator: StudentValidator.middleName,
                          ),
                        ),
                        SizedBox(width: 5),
                        Expanded(
                          child: TextFormField(
                            controller: suffixNameController,
                            decoration: customInputDecoration('Suffix', Icons.person),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Birth Date",
                              style: TextStyle(
                                color: Color.fromARGB(255, 206, 104, 115),
                                fontWeight: FontWeight.bold,
                                fontSize: screenSize.height * 0.02,
                              ),
                            ),
                            SizedBox(height: 10),
                            InkWell(
                              onTap: () async {
                                final pickedDate = await showDatePicker(
                                    context: context,
                                    firstDate: DateTime(2000),
                                    lastDate: DateTime(2100));
                                if (pickedDate != null) {
                                  setState(() {
                                    selectedbirthDate = pickedDate;
                                  });
                                }
                              },
                              child: Container(
                                height: screenSize.height * 0.06,
                                decoration: BoxDecoration(
                                  color: Color.fromARGB(204, 206, 104, 115), 
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: Colors.transparent,
                                  ),
                                ),
                                padding: const EdgeInsets.all(10),
                                child: Text(
                                    selectedbirthDate != null
                                        ? DateFormat('MMMM d yyyy')
                                        .format(selectedbirthDate!)
                                        : 'Birth Date',
                                    style: TextStyle(
                                      color:  Colors.black,
                                      fontSize: screenSize.height * 0.02,
                                    ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        Flexible(
                          flex: 1,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Gender",
                                style: TextStyle(
                                  color: Color.fromARGB(255, 206, 104, 115),
                                  fontWeight: FontWeight.bold,
                                  fontSize: screenSize.height * 0.02,
                                ),
                              ),
                              SizedBox(height: 10),
                              Row(
                                children: [
                                  Row(
                                    children: [
                                      Radio<String>(
                                        value: "Male",
                                        groupValue: selectedGender,
                                        activeColor: Colors.black,
                                        onChanged: (value) {
                                          setState(() {
                                            selectedGender = value;
                                          });
                                        },
                                      ),
                                      Text("Male", 
                                        style: TextStyle(
                                          color: Color.fromARGB(255, 206, 104, 115),
                                          fontWeight: FontWeight.bold,
                                          fontSize: screenSize.height * 0.012,
                                        )
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      Radio<String>(
                                        value: "Female",
                                        groupValue: selectedGender,
                                        activeColor: Colors.black,
                                        onChanged: (value) {
                                          setState(() {
                                            selectedGender = value;
                                          });
                                        },
                                      ),
                                      Text("Female", 
                                        style: TextStyle(
                                          color: Color.fromARGB(255, 206, 104, 115),
                                          fontWeight: FontWeight.bold,
                                          fontSize: screenSize.height * 0.012,
                                        )
                                      ),
                                    ],
                                  ),
                                ],
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Text("Grade Applying For",
                      style: TextStyle(
                        color: Color.fromARGB(255, 206, 104, 115),
                        fontWeight: FontWeight.bold,
                        fontSize: screenSize.height * 0.02,
                      ),
                    ),
                    TextFormField(
                      controller: gradeController,
                      decoration: customInputDecoration('Grade Level', Icons.school),
                      validator: StudentValidator.gradeLevel,
                      keyboardType: TextInputType.number,
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Text(
                          "Student Type",
                          style: TextStyle(
                            color: Color.fromARGB(255, 206, 104, 115),
                            fontWeight: FontWeight.bold,
                            fontSize: screenSize.height * 0.02,
                          ),
                        ),
                        Row(
                          children: [
                            Radio<String>(
                              value: "Old",
                              groupValue: selectedStudentType,
                              activeColor: Colors.black,
                              onChanged: (value) {
                                setState(() {
                                  selectedStudentType = value;
                                });
                              },
                            ),
                            Text("Old", 
                              style: TextStyle(
                                color: Color.fromARGB(255, 206, 104, 115),
                                fontWeight: FontWeight.bold,
                                fontSize: screenSize.height * 0.016,
                              )
                            ),
                          ],
                        ),
                        Expanded(
                          child: Row(
                            children: [
                              Radio<String>(
                                value: "Transferee",
                                groupValue: selectedStudentType,
                                activeColor: Colors.black,
                                onChanged: (value) {
                                  setState(() {
                                    selectedStudentType = value;
                                  });
                                },
                              ),
                              Text("Transferee", 
                                style: TextStyle(
                                  color: Color.fromARGB(255, 206, 104, 115),
                                  fontWeight: FontWeight.bold,
                                  fontSize: screenSize.height * 0.016,
                                )
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 5),
                    if(selectedStudentType == 'Transferee')...[
                      Text("Previous School",
                        style: TextStyle(
                          color: Color.fromARGB(255, 206, 104, 115),
                          fontWeight: FontWeight.bold,
                          fontSize: screenSize.height * 0.02,
                        ),
                      ),
                      TextFormField(
                        controller: transfereeController,
                        decoration: customInputDecoration('Previous School', Icons.school),
                        validator: StudentValidator.previousSchool,
                      )
                    ],
                    SizedBox(height: 5),
                    Text("Student LRN",
                      style: TextStyle(
                        color: Color.fromARGB(255, 206, 104, 115),
                        fontWeight: FontWeight.bold,
                        fontSize: screenSize.height * 0.02,
                      ),
                    ),
                    TextFormField(
                      controller: lrnController,
                      decoration: customInputDecoration('Learner Reference Number / LRN', Icons.numbers),
                      validator: StudentValidator.lrnStudent,
                      keyboardType: TextInputType.number,
                    ),
                    SizedBox(height: 10),
                    Text("Address",
                      style: TextStyle(
                        color: Color.fromARGB(255, 206, 104, 115),
                        fontWeight: FontWeight.bold,
                        fontSize: screenSize.height * 0.02,
                      ),
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      controller: addressController,
                      decoration: customInputDecoration('Address', Icons.home),
                      validator: StudentValidator.address,
                    ),
                    SizedBox(height: 10),
                    Text("Contact Number",
                      style: TextStyle(
                        color: Color.fromARGB(255, 206, 104, 115),
                        fontWeight: FontWeight.bold,
                        fontSize: screenSize.height * 0.02,
                      ),
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      controller: contactController,
                      decoration: customInputDecoration('Contact Number', Icons.phone),
                      validator: StudentValidator.contact,
                      keyboardType: TextInputType.number,
                    ),
                    SizedBox(height: 10),
                    Text("Email Address:",
                      style: TextStyle(
                        color: Color.fromARGB(255, 206, 104, 115),
                        fontWeight: FontWeight.bold,
                        fontSize: screenSize.height * 0.02,
                      ),
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      controller: emailController,
                      decoration: customInputDecoration('Email Address', Icons.email),
                      validator: StudentValidator.email,
                    ),
                    SizedBox(height: 10),
                    Align(
                      alignment: Alignment.bottomRight,
                      child: ElevatedButton(
                        onPressed: () async {
                          String? middleName = middleNameController.text.isEmpty ? null : middleNameController.text;
                          String? suffixName = suffixNameController.text.isEmpty ? null : suffixNameController.text;
                          String? transferee = transfereeController.text.isEmpty ? null : transfereeController.text;

                          if (!formKey.currentState!.validate()) return;

                          bool lrnExists = await StudentRepository.checkLrn(lrnController.text);
                          if (lrnExists) {
                            Get.snackbar(
                              "Error",
                              "This LRN is already registered",
                              snackPosition: SnackPosition.BOTTOM,
                              backgroundColor: Colors.red,
                              colorText: Colors.white,
                            );
                            return;
                          }

                          if (selectedbirthDate == null) {
                            Get.snackbar(
                              "Error",
                              "Please Select Birth Date",
                              snackPosition: SnackPosition.BOTTOM,
                              backgroundColor: Colors.red,
                              colorText: Colors.white,
                            );
                            return;
                          }

                          if (selectedGender == null) {
                            Get.snackbar(
                              "Error",
                              "Please Select Gender",
                              snackPosition: SnackPosition.BOTTOM,
                              backgroundColor: Colors.red,
                              colorText: Colors.white,
                            );
                            return;
                          }

                          if (selectedStudentType == null) {
                            Get.snackbar(
                              "Error",
                              "Please Select Student Type",
                              snackPosition: SnackPosition.BOTTOM,
                              backgroundColor: Colors.red,
                              colorText: Colors.white,
                            );
                            return;
                          }

                          if (selectedStudentType == "Transferee" && transferee == null) {
                            Get.snackbar(
                              "Error",
                              "Please Enter Previous School",
                              snackPosition: SnackPosition.BOTTOM,
                              backgroundColor: Colors.red,
                              colorText: Colors.white,
                            );
                            return;
                          }

                          Get.off(() => DocumentScreen(
                            first: firstNameController.text,
                            last: lastNameController.text,
                            middle: middleName,
                            suffix: suffixName,
                            birthDate: selectedbirthDate!,      
                            gender: selectedGender!,            
                            gradelevel: gradeController.text,
                            type: selectedStudentType!,         
                            previous: transferee,
                            lrn: lrnController.text,
                            address: addressController.text,
                            contact: contactController.text,
                            email: emailController.text,
                          ));
                        },
                        child: Text("NEXT",
                          style: TextStyle(
                            color: Colors.black
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Color.fromARGB(204, 206, 104, 115)
                        ),
                      )
                    )
                  ],
                ),
              ),
            ),
          )
        ),
        ],
      )
    );
  }
}


