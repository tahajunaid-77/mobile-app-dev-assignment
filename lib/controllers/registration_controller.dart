import 'package:flutter/material.dart';
import '../enums/gender_enum.dart';
import '../models/user_model.dart';
import '../validators/app_validator.dart';

class RegistrationController {
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  Gender? selectedGender;
  bool obscurePassword = true;
  bool obscureConfirmPassword = true;

  String? firstNameError;
  String? lastNameError;
  String? emailError;
  String? genderError;
  String? passwordError;
  String? confirmPasswordError;

  bool get isFormValid {
    return firstNameError == null &&
        lastNameError == null &&
        emailError == null &&
        genderError == null &&
        passwordError == null &&
        confirmPasswordError == null &&
        firstNameController.text.isNotEmpty &&
        lastNameController.text.isNotEmpty &&
        emailController.text.isNotEmpty &&
        selectedGender != null &&
        passwordController.text.isNotEmpty &&
        confirmPasswordController.text.isNotEmpty;
  }

  void validateFirstName() {
    firstNameError =
        AppValidator.validateName(firstNameController.text, 'First Name');
  }

  void validateLastName() {
    lastNameError =
        AppValidator.validateName(lastNameController.text, 'Last Name');
  }

  void validateEmail() {
    emailError = AppValidator.validateEmail(emailController.text);
  }

  void validateGender() {
    genderError = selectedGender == null ? 'Please select a gender' : null;
  }

  void validatePassword() {
    passwordError = AppValidator.validatePassword(passwordController.text);
    if (confirmPasswordController.text.isNotEmpty) {
      validateConfirmPassword();
    }
  }

  void validateConfirmPassword() {
    confirmPasswordError = AppValidator.validateConfirmPassword(
      confirmPasswordController.text,
      passwordController.text,
    );
  }

  void validateAll() {
    validateFirstName();
    validateLastName();
    validateEmail();
    validateGender();
    validatePassword();
    validateConfirmPassword();
  }

  UserModel buildUser() {
    return UserModel(
      firstName: firstNameController.text.trim(),
      lastName: lastNameController.text.trim(),
      email: emailController.text.trim(),
      gender: selectedGender!,
      password: passwordController.text,
    );
  }

  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
  }
}
