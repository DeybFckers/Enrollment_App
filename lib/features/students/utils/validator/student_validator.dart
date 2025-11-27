class StudentValidator {
  static String? firstName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter First Name';
    }
    return null;
  }

  static String? lastName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter Last Name';
    }
    return null;
  }

  static String? middleName(String? value) {
  if (value == null || value.isEmpty) {
    return null;
  }

  if (value.length < 2) {
    return 'Please enter full Middle Name, not just an initial';
  }

  return null;
}

  static String? gradeLevel(String? value) {
  if (value == null || value.isEmpty) {
    return 'Please enter your Grade level';
  }

  if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
    return 'Grade level must contain only numbers';
  }

  int grade = int.parse(value);

  if (grade < 1 || grade > 12) {
    return 'Grade level must be between 1 and 12';
  }

  return null;
  }

  static String? previousSchool(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your Grade level';
    }
    return null;
  }

  static String? lrnStudent(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your Learner Reference Number';
    }
    if (value.length != 12) {
    return 'lrn Number must be 12 digits';
  }
    return null;
  }

  static String? address(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter Address';
    }
    return null;
  }

  static String? contact(String? value) {
  if (value == null || value.isEmpty) {
    return 'Please enter Contact Number';
  }

  if (value.length != 11) {
    return 'Contact Number must be 11 digits';
  }

  if (!value.startsWith('09')) {
    return 'Contact Number must start with 09';
  }

  if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
    return 'Contact Number must contain only numbers';
  }

  return null;
  }


  static String? email(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter Email Address';
    }

    final emailRegex = RegExp(r'^[\w-.]+@([\w-]+\.)+[\w]{2,4}$');
    if (!emailRegex.hasMatch(value)) {
      return 'Enter a valid Email Address';
    }

    return null;
  }

}
