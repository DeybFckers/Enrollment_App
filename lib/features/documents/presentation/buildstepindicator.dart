import 'dart:typed_data';
import 'package:flutter/material.dart';

Widget buildStepIndicator({
  Uint8List? psaBytes,
  Uint8List? reportCardBytes,
  Uint8List? idPictureBytes,
}) {
  int completedSteps = 0;
  if (psaBytes != null) completedSteps++;
  if (reportCardBytes != null) completedSteps++;
  if (idPictureBytes != null) completedSteps++;

  return Column(
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
         
          CircleAvatar(
            radius: 12,
            backgroundColor: completedSteps >= 1 ? Colors.green : Colors.grey,
            child: Text('1', style: TextStyle(color: Colors.white, fontSize: 12)),
          ),
          Container(
            width: 40,
            height: 3,
            color: completedSteps >= 1 ? Colors.green : Colors.grey,
          ),
          
          CircleAvatar(
            radius: 12,
            backgroundColor: completedSteps >= 2 ? Colors.green : Colors.grey,
            child: Text('2', style: TextStyle(color: Colors.white, fontSize: 12)),
          ),
          Container(
            width: 40,
            height: 3,
            color: completedSteps >= 2 ? Colors.green : Colors.grey,
          ),
          
          CircleAvatar(
            radius: 12,
            backgroundColor: completedSteps >= 3 ? Colors.green : Colors.grey,
            child: Text('3', style: TextStyle(color: Colors.white, fontSize: 12)),
          ),
        ],
      ),
      SizedBox(height: 8),
      Text('$completedSteps/3 completed',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
      SizedBox(height: 20),
    ],
  );
}
