import 'package:flutter/material.dart';

class Register extends StatelessWidget {
  const Register({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 100,
        backgroundColor: Colors.blueGrey,
      ),
      body: Container(
        decoration: BoxDecoration(color: Colors.blueGrey),
        child: SingleChildScrollView(
          child: Center(
            child: Column(
              children: [
                Title(),
                Container(
                  padding: EdgeInsets.all(20.0),
                  constraints: BoxConstraints(
                    minHeight: 500.0,
                    maxWidth: 320.0
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.white,
                  ),
                  child: LoginForm(),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class Title extends StatelessWidget {
  const Title({
    super.key,
  });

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
        'Register',
        style: TextStyle(
          color: Colors.black,
          fontSize: 20,
          letterSpacing: 5,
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
        spacing: 5,
        children: [
          inputField(title: 'Name', message: 'Must add your name'),
          inputField(title: 'Lastname', message: 'Must add your lastname'),
          inputField(title: 'Email', message: 'Email can\'t be empty'),
          inputField(title: 'Password', message: 'Password can\'t be empty'),
          Text(''),
          SubmitButton(formKey: _formKey),
        ],
      ),
    );
  }

  Column inputField({required title, required message}) {
    return Column(
      children: [
        Text(title, style: TextStyle(height: 4, fontSize: 10)),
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
            Navigator.pushNamed(
              context,
              '/login'
            );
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
        backgroundColor: Colors.grey,
        padding: EdgeInsets.all(15),
        shape: BeveledRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(10),
        ),
      ),
      onPressed: () {
        if (_formKey.currentState!.validate()) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Center(
                child: Text(
                  'Register success',
                  style: TextStyle(color: Colors.white),
                ),
              ),
              padding: EdgeInsets.all(30),
              backgroundColor: Colors.lightGreen,
            ),
          );
        }
      },
      child: Text(
        'Register',
        style: TextStyle(color: Colors.white, letterSpacing: 5),
      ),
    );
  }
}
