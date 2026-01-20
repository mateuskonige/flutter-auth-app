import 'package:auth_app/components/form/input_field.dart';
import 'package:auth_app/components/form/my_button.dart';
import 'package:auth_app/components/square_tile.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class RegisterScreen extends StatefulWidget {
  final Function()? onTap;
  const RegisterScreen({super.key, required this.onTap});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _passwordConfirmationController =
      TextEditingController();

  String _errorMessage = "";
  bool _isLoading = false;

  Future<void> signUserIn() async {
    if (_isLoading) return;

    setState(() {
      _errorMessage = "";
      _isLoading = true;
    });

    try {
      if (_passwordController.text == _passwordConfirmationController.text) {
        await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: _emailController.text.trim(),
          password: _passwordController.text,
        );
      } else {
        _errorMessage = "Passwords don't match";
        setState(() {});
      }
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;

      setState(() {
        if (e.code == 'user-not-found') {
          _errorMessage = 'No user found for that email.';
        } else if (e.code == 'wrong-password') {
          _errorMessage = 'Wrong password provided for that user.';
        } else {
          _errorMessage = 'Erro ao autenticar.';
        }
        _isLoading = false;
      });
      return;
    }

    if (!mounted) return;
    setState(() {
      _isLoading = false;
    });
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _passwordConfirmationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey.shade100,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.all(24),
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.lock_outline, size: 84, color: Colors.blueGrey),

                  SizedBox(height: 12),

                  // welcome text
                  Text(
                    "Let's create an account for you!",
                    style: TextStyle(color: Colors.blueGrey.shade600),
                  ),

                  SizedBox(height: 48),

                  // form fields
                  InputField(
                    hintText: "E-mail",
                    controller: _emailController,
                    obscureText: false,
                  ),

                  SizedBox(height: 12),

                  InputField(
                    hintText: "Password",
                    controller: _passwordController,
                    obscureText: true,
                  ),

                  SizedBox(height: 12),

                  InputField(
                    hintText: "Confirm Password",
                    controller: _passwordConfirmationController,
                    obscureText: true,
                  ),

                  SizedBox(height: 48),

                  if (_errorMessage.isNotEmpty)
                    Text(
                      _errorMessage,
                      style: const TextStyle(color: Colors.red),
                    ),

                  // enter button
                  MyButton(
                    title: "Sign Up",
                    onTap: _isLoading ? null : signUserIn,
                    isLoading: _isLoading,
                  ),

                  SizedBox(height: 48),
                  // or continue with
                  Row(
                    children: [
                      Expanded(child: Divider()),
                      SizedBox(width: 12),
                      Text(
                        "OR CONTINUE WITH",
                        style: TextStyle(color: Colors.blueGrey.shade400),
                      ),
                      SizedBox(width: 12),
                      Expanded(child: Divider()),
                    ],
                  ),

                  SizedBox(height: 48),

                  // google apple
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SquareTile(
                        imageName: "lib/assets/g_logo.png",
                        onTap: () {},
                      ),
                      SizedBox(width: 24),
                      SquareTile(
                        imageName: "lib/assets/apple_logo.png",
                        onTap: () {},
                      ),
                    ],
                  ),

                  SizedBox(height: 48),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Already have an account?",
                        style: TextStyle(color: Colors.blueGrey.shade600),
                      ),
                      SizedBox(width: 4),
                      GestureDetector(
                        onTap: widget.onTap,
                        child: Text(
                          "Login here!",
                          style: TextStyle(
                            color: Colors.blue,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
