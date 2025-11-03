//ignore: file_names
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class Groceryitemtiles extends StatelessWidget {
  final String itemName;
  final String itemPrice;
  // ignore: non_constant_identifier_names
  final String Imagepath;
  // ignore: prefer_typing_uninitialized_variables
  final color;
  void Function()? onPressed;

  Groceryitemtiles({
    super.key,
    required this.itemName,
    required this.itemPrice,
    // ignore: non_constant_identifier_names
    required this.Imagepath,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color[100],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            //items image
            Image.asset(Imagepath, height: 64),
            //iitem name
            Text(itemName),
            //price+button
            MaterialButton(
              onPressed: onPressed,
              color: color[800],
              child: Text(
                '\$$itemPrice',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
