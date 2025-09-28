import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:uni_application/auth/auth_service.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        toolbarHeight: 100,
        centerTitle: true,
        title: Text(
          'Welcome',
          style: TextStyle(fontSize: 30, color: Colors.black),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(color: Colors.white),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Title(),
                Card(
                  elevation: 10,
                  child: Container(
                    padding: EdgeInsets.all(20.0),
                    width: 320,
                    height: 400,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.white,
                    ),
                    child: LoginForm(),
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
      height: 50,
      width: 320,
      alignment: AlignmentGeometry.center,
      margin: EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.white,
      ),
      child: Text(
        'Login',
        style: TextStyle(color: Colors.black, fontSize: 20, letterSpacing: 5),
      ),
    );
  }
}

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          inputField(
            title: 'Email',
            message: 'Must add your name',
            controller: _emailController,
          ),
          inputField(
            title: 'Passsword',
            message: 'Email can\'t be empty',
            controller: _passwordController,
          ),
          TextButton(
            onPressed: () {
              Navigator.pushNamed(context, '/register');
            },
            child: Text(
              'Dont have an account yet?',
              style: TextStyle(color: Colors.black),
            ),
          ),
          SubmitButton(
            formKey: _formKey,
            emailController: _emailController,
            passwordController: _passwordController,
          ),
        ],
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
        Text(title, style: TextStyle(height: 4, fontSize: 15)),
        TextFormField(
          controller: controller,
          decoration: InputDecoration(
            filled: true,
            fillColor: const Color.fromARGB(255, 204, 204, 204),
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
        iconSize: 20,
        backgroundColor: Colors.white,
        iconColor: Colors.black,
        padding: EdgeInsets.all(15),
        elevation: 10,
        shape: CircleBorder(),
      ),
      onPressed: () async {
        if (_formKey.currentState!.validate()) {
          try {
            await authService.value.signIn(
              email: emailController.text.trim(),
              password: passwordController.text.trim(),
            );
            if (context.mounted) Navigator.pushReplacementNamed(context, '/home');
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
            if (e.code == 'user-not-found') {
              message = 'Not user found for that email.';
            } else if (e.code == 'wrong-password') {
              message = 'Wrong password for that user.';
            }
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(message), backgroundColor: Colors.red),
              );
            }
          }
        }
      },
      child: Icon(Icons.arrow_forward, fontWeight: FontWeight.bold),
    );
  }
}
