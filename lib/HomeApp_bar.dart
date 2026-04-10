import 'package:flutter/material.dart';

class HomeappBar extends StatefulWidget {
  const HomeappBar({super.key});

  @override
  State<HomeappBar> createState() => _HomeappBarState();
}

class _HomeappBarState extends State<HomeappBar> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.all(20),
      child: Row(
        children: [
          Padding(padding: EdgeInsets.only(left: 20),
          child: Text(
            "Notes pad",
            style: TextStyle(
              color: const Color.fromARGB(255, 57, 124, 179),
              fontSize: 23,
              fontWeight: FontWeight.bold
            ),
          ),
          )
        ],
      ),
    );
  }
}