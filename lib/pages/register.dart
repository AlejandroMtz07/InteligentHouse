import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:uni_application/auth/auth_service.dart';

class Register extends StatelessWidget {
  const Register({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 50,
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0.0,
      ),
      body: Container(
        decoration: BoxDecoration(color: Colors.white),
        child: SingleChildScrollView(
          child: Center(
            child: Column(
              children: [
                Title(),
                Card(
                  elevation: 10,
                  child: Container(
                    padding: EdgeInsets.all(30.0),
                    constraints: BoxConstraints(
                      minHeight: 500.0,
                      maxWidth: 320.0,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.white,
                    ),
                    child: RegisterForm(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class Title extends StatelessWidget {
  const Title({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 90,
      width: 320,
      alignment: AlignmentGeometry.center,
      margin: EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.white,
      ),
      child: Text(
        'Register',
        style: TextStyle(color: Colors.black, fontSize: 20, letterSpacing: 5),
      ),
    );
  }
}

class RegisterForm extends StatefulWidget {
  const RegisterForm({super.key});

  @override
  State<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<RegisterForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Center(
        child: Column(
          spacing: 5,
          children: [
            inputField(
              title: 'Email',
              message: 'Email can\'t be empty',
              controller: _emailController,
            ),
            inputField(
              title: 'Password',
              message: 'Password can\'t be empty',
              controller: _passwordController,
            ),
            Text(''),
            SubmitButton(
              formKey: _formKey,
              emailController: _emailController,
              passwordController: _passwordController,
            ),
          ],
        ),
      ),
    );
  }

  Column inputField({
    required title,
    required message,
    required TextEditingController controller,
    bool obscure = false,
  }) {
    return Column(
      children: [
        Text(title, style: TextStyle(height: 3, fontSize: 15)),
        TextFormField(
          controller: controller,
          obscureText: obscure,
          decoration: InputDecoration(
            filled: true,
            fillColor: const Color.fromARGB(255, 199, 199, 199),
          ),
          textAlign: TextAlign.center,
          validator: (value) {
            if (value?.trim() == null || value!.trim().isEmpty) {
              return message;
            }
            return null;
          },
        ),
      ],
    );
  }
}

class SubmitButton extends StatelessWidget {
  const SubmitButton({
    super.key,
    required GlobalKey<FormState> formKey,
    required this.emailController,
    required this.passwordController,
  }) : _formKey = formKey;

  final GlobalKey<FormState> _formKey;
  final TextEditingController emailController;
  final TextEditingController passwordController;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        elevation: 10,
        backgroundColor: Colors.white,
        shadowColor: Colors.blue,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(10),
        ),
      ),
      onPressed: () async {
        if (_formKey.currentState!.validate()) {
          try {
            await authService.value.createAccount(
              email: emailController.text.trim(),
              password: passwordController.text.trim(),
            );

            if (context.mounted) Navigator.pushReplacementNamed(context, '/login');
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Register success'),
                  backgroundColor: Colors.lightGreen,
                ),
              );
            }
          } on FirebaseAuthException catch (e) {
            String message = '${e.message}';
            if (e.code == 'email-already-in-use') {
              message = 'Email already registered.';
            } else if (e.code == 'weak-password') {
              message = 'Weak password.';
            }
            if(context.mounted){
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(message), backgroundColor: Colors.red),
              );
            }
          }
        }
      },
      child: Text(
        'Register',
        style: TextStyle(color: Colors.black, letterSpacing: 2),
      ),
    );
  }
}
