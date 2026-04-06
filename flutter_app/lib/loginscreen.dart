import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  // Function to handle user login
  Future<void> _login() async {
    String email = _emailController.text;
    String password = _passwordController.text;

    // Check if email or password are empty
    if (email.isEmpty || password.isEmpty) {
      _showDialog("Please enter both email and password.");
      return;
    }

    // Send the login request to the Node.js server
    try {
      final response = await http.post(
        // Use your machine's local IP address here (replace '192.168.x.x' with your actual IP)
        Uri.parse('http://192.168.0.109:3000/login'), // UPDATED IP address here
        body: json.encode({'email': email, 'password': password}),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        // Success: Navigate to the menu page
        Navigator.pushReplacementNamed(context, '/menu');
      } else {
        // Failure: Show error message
        _showDialog('Login failed: ${response.body}');
      }
    } catch (e) {
      // Handle connection errors
      _showDialog('Error: $e');
    }
  }

  // Function to show error dialog
  void _showDialog(String message) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Error"),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("OK"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [_buildBackgroundImage(), _buildLoginContainer(context)],
      ),
    );
  }

  Widget _buildBackgroundImage() {
    return Image.asset(
      "assets/splashscreen.png", // Your splash screen image
      height: 550,
      width: double.infinity,
      fit: BoxFit.cover,
    );
  }

  Widget _buildLoginContainer(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        padding: EdgeInsets.all(16),
        height: 400,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Welcome",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            _buildTextField(Icons.mail, "Email", _emailController),
            SizedBox(height: 10),
            _buildTextField(
              Icons.lock,
              "Password",
              _passwordController,
              obscureText: true,
            ),
            SizedBox(height: 20),
            _buildButton("Login", Color(0xff2e236c), Colors.white, _login),
            TextButton(
              onPressed: () {
                // Handle Forgot Password functionality if needed
              },
              child: Text(
                "Forgot Password?",
                style: TextStyle(color: Colors.grey),
              ),
            ),
            _buildButton("Sign Up", Colors.white, Colors.black, () {
              // Navigate to Signup screen
              Navigator.pushReplacementNamed(context, '/signup');
            }, outlined: true),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(
    IconData icon,
    String label,
    TextEditingController controller, {
    bool obscureText = false,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, size: 18),
        border: UnderlineInputBorder(),
      ),
    );
  }

  Widget _buildButton(
    String text,
    Color bgColor,
    Color textColor,
    VoidCallback onPressed, {
    bool outlined = false,
  }) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: bgColor,
        foregroundColor: textColor,
        minimumSize: Size(double.infinity, 45),
        side: outlined ? BorderSide(color: Colors.grey) : null,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: Text(
        text,
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }
}
