import 'package:flutter/material.dart';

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

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          inputField(title: 'Name', message: 'Must add your name'),
          inputField(title: 'Email', message: 'Email can\'t be empty'),
          TextButton(
            onPressed: () {
              Navigator.pushNamed(context, '/register');
            },
            child: Text('Dont have an account yet?',style: TextStyle(color: Colors.black),),
          ),
          SubmitButton(formKey: _formKey),
        ],
      ),
    );
  }

  Column inputField({required title, required message}) {
    return Column(
      children: [
        Text(title, style: TextStyle(height: 4, fontSize: 15)),
        TextFormField(
          decoration: InputDecoration(
            filled: true,
            fillColor: const Color.fromARGB(255, 204, 204, 204),
          ),
          textAlign: TextAlign.center,
          validator: (value) {
            if (value?.trim() == null || value!.trim().isEmpty) {
              return message;
            }
            //If the credentials are valid, redirect to the homepage
            Navigator.pushReplacementNamed(context, '/home');
            return null;
          },
        ),
      ],
    );
  }
}

class SubmitButton extends StatelessWidget {
  const SubmitButton({super.key, required GlobalKey<FormState> formKey})
    : _formKey = formKey;

  final GlobalKey<FormState> _formKey;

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
      onPressed: () {
        if (_formKey.currentState!.validate()) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Center(
                child: Text(
                  'Login success',
                  style: TextStyle(color: Colors.white),
                ),
              ),
              padding: EdgeInsets.all(30),
              backgroundColor: Colors.lightGreen,
            ),
          );
        }
      },
      child: Icon(
        Icons.arrow_forward,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
