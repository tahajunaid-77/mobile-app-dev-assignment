import 'package:flutter/material.dart';
import '../controllers/auth_controller.dart';
import '../controllers/registration_controller.dart';
import '../enums/gender_enum.dart';

class RegistrationScreen extends StatefulWidget {
  final AuthController authController;

  const RegistrationScreen({super.key, required this.authController});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final RegistrationController _ctrl = RegistrationController();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _rebuild() => setState(() {});

  void _onSubmit() {
    setState(() => _ctrl.validateAll());

    if (!_ctrl.isFormValid) return;

    if (widget.authController.emailExists(_ctrl.emailController.text.trim())) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('An account with this email already exists.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final user = _ctrl.buildUser();
    widget.authController.registerUser(user);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Welcome, ${user.firstName}! Registration successful.'),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 2),
      ),
    );

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) Navigator.of(context).pop();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text('Create Account'),
        centerTitle: true,
        backgroundColor: theme.primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 8),
              _buildHeader(),
              const SizedBox(height: 32),
              _buildFirstNameField(),
              const SizedBox(height: 16),
              _buildLastNameField(),
              const SizedBox(height: 16),
              _buildEmailField(),
              const SizedBox(height: 16),
              _buildGenderDropdown(),
              const SizedBox(height: 16),
              _buildPasswordField(),
              const SizedBox(height: 16),
              _buildConfirmPasswordField(),
              const SizedBox(height: 32),
              _buildSubmitButton(),
              const SizedBox(height: 16),
              _buildLoginLink(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        CircleAvatar(
          radius: 40,
          backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
          child: Icon(
            Icons.person_add_rounded,
            size: 40,
            color: Theme.of(context).primaryColor,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Join Us Today',
          style: Theme.of(context)
              .textTheme
              .headlineSmall
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          'Fill in the form below to create your account',
          style: Theme.of(context)
              .textTheme
              .bodyMedium
              ?.copyWith(color: Colors.grey[600]),
        ),
      ],
    );
  }

  Widget _buildFirstNameField() {
    return _InputCard(
      child: TextFormField(
        controller: _ctrl.firstNameController,
        textCapitalization: TextCapitalization.words,
        decoration: _inputDecoration(
          label: 'First Name',
          hint: 'Enter your first name',
          icon: Icons.person_outline,
          errorText: _ctrl.firstNameError,
        ),
        onChanged: (_) => setState(() => _ctrl.validateFirstName()),
      ),
    );
  }

  Widget _buildLastNameField() {
    return _InputCard(
      child: TextFormField(
        controller: _ctrl.lastNameController,
        textCapitalization: TextCapitalization.words,
        decoration: _inputDecoration(
          label: 'Last Name',
          hint: 'Enter your last name',
          icon: Icons.person_outline,
          errorText: _ctrl.lastNameError,
        ),
        onChanged: (_) => setState(() => _ctrl.validateLastName()),
      ),
    );
  }

  Widget _buildEmailField() {
    return _InputCard(
      child: TextFormField(
        controller: _ctrl.emailController,
        keyboardType: TextInputType.emailAddress,
        decoration: _inputDecoration(
          label: 'Email Address',
          hint: 'example@email.com',
          icon: Icons.email_outlined,
          errorText: _ctrl.emailError,
        ),
        onChanged: (_) => setState(() => _ctrl.validateEmail()),
      ),
    );
  }

  Widget _buildGenderDropdown() {
    return _InputCard(
      child: DropdownButtonFormField<Gender>(
        value: _ctrl.selectedGender,
        decoration: _inputDecoration(
          label: 'Gender',
          hint: 'Select your gender',
          icon: Icons.wc_outlined,
          errorText: _ctrl.genderError,
        ),
        items: Gender.values
            .map(
              (g) => DropdownMenuItem(value: g, child: Text(g.displayName)),
            )
            .toList(),
        onChanged: (value) {
          setState(() {
            _ctrl.selectedGender = value;
            _ctrl.validateGender();
          });
        },
      ),
    );
  }

  Widget _buildPasswordField() {
    return _InputCard(
      child: TextFormField(
        controller: _ctrl.passwordController,
        obscureText: _ctrl.obscurePassword,
        decoration: _inputDecoration(
          label: 'Password',
          hint: 'Min 6 chars, 1 uppercase, 1 special',
          icon: Icons.lock_outline,
          errorText: _ctrl.passwordError,
          suffixIcon: IconButton(
            icon: Icon(
              _ctrl.obscurePassword
                  ? Icons.visibility_outlined
                  : Icons.visibility_off_outlined,
            ),
            onPressed: () =>
                setState(() => _ctrl.obscurePassword = !_ctrl.obscurePassword),
          ),
        ),
        onChanged: (_) => setState(() => _ctrl.validatePassword()),
      ),
    );
  }

  Widget _buildConfirmPasswordField() {
    return _InputCard(
      child: TextFormField(
        controller: _ctrl.confirmPasswordController,
        obscureText: _ctrl.obscureConfirmPassword,
        decoration: _inputDecoration(
          label: 'Confirm Password',
          hint: 'Re-enter your password',
          icon: Icons.lock_outline,
          errorText: _ctrl.confirmPasswordError,
          suffixIcon: IconButton(
            icon: Icon(
              _ctrl.obscureConfirmPassword
                  ? Icons.visibility_outlined
                  : Icons.visibility_off_outlined,
            ),
            onPressed: () => setState(
              () => _ctrl.obscureConfirmPassword = !_ctrl.obscureConfirmPassword,
            ),
          ),
        ),
        onChanged: (_) => setState(() => _ctrl.validateConfirmPassword()),
      ),
    );
  }

  Widget _buildSubmitButton() {
    final isValid = _ctrl.isFormValid;
    return ElevatedButton(
      onPressed: isValid ? _onSubmit : null,
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
        disabledBackgroundColor: Colors.grey[300],
      ),
      child: const Text(
        'Create Account',
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildLoginLink() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Already have an account? ',
          style: TextStyle(color: Colors.grey[600]),
        ),
        GestureDetector(
          onTap: () => Navigator.of(context).pop(),
          child: Text(
            'Sign In',
            style: TextStyle(
              color: Theme.of(context).primaryColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  InputDecoration _inputDecoration({
    required String label,
    required String hint,
    required IconData icon,
    String? errorText,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      prefixIcon: Icon(icon),
      errorText: errorText,
      suffixIcon: suffixIcon,
      border: InputBorder.none,
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    );
  }
}

class _InputCard extends StatelessWidget {
  final Widget child;
  const _InputCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }
}
