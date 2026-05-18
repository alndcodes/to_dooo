import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'home.dart';

void main() {
  runApp(ToDo());
}

class ToDo extends StatelessWidget {
  const ToDo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(textTheme: GoogleFonts.montserratTextTheme()),
      home: Register(),
    );
  }
}

class Register extends StatefulWidget {
  Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  TextEditingController _nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF9F7F2),
      appBar: AppBar(
        backgroundColor: Color(0xFF152E3D),
        title: Text(
          "ToDooo",
          style: GoogleFonts.montserrat(
            color: Color(0xFFF9F7F2),
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 8,

        children: [
          Text("Enter your name:", style: GoogleFonts.montserrat()),

          Padding(
            padding: const EdgeInsets.only(left: 24, right: 24),
            child: TextFormField(
              controller: _nameController,
              decoration: InputDecoration(
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFF152E3D), width: 2),
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
          Text(
            "Your name will be displayed throughout the app",
            style: GoogleFonts.montserrat(color: Colors.black38),
          ),
          ElevatedButton(
            onPressed: () {
              if (_nameController.text.isNotEmpty) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Home(username: _nameController.text),
                  ),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("Name Cannot be empty!"),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },

            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFFC4A560),
              minimumSize: Size(150, 40),
            ),
            child: Text(
              "Enter",
              style: GoogleFonts.montserrat(color: Color(0xFF152E3D)),
            ),
          ),
        ],
      ),
    );
  }
}
