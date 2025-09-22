import 'package:flutter/material.dart';
import 'package:uni_application/pages/home.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(color: Colors.blueGrey),
        child: Center(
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
          Text('Dont have an account yet?', style: TextStyle(height: 4)),
          ElevatedButton(
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Center(
                      child: Text(
                        'Login success',
                        style: TextStyle(
                          color: Colors.white
                        ),
                      ),
                    ),
                    padding: EdgeInsets.all(30),
                    backgroundColor: Colors.lightGreen,
                  ),
                );
              }
            },
            child: Text('Login'),
          ),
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
            fillColor: const Color.fromARGB(255, 199, 199, 199),
          ),
          textAlign: TextAlign.center,
          validator: (value) {
            if (value?.trim() == null || value!.trim().isEmpty) {
              return message;
            }
            //If the credentials are valid, redirect to the homepage
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>const Home()));
            return null;
          },
        ),
      ],
    );
  }
}
