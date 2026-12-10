import 'package:flutter/material.dart';

class ButtonWidget extends StatelessWidget {
  const new({
    super.key,
    required this.text,
    required this.onPressed,
    this.icon,
    this.height = 55,
  });

  final String text;
  final VoidCallback? onPressed;
  final IconData? icon;
  final double height;

  @override
  Widget build(BuildContext context){
    return SizedBox(
      width: double.infinity,
      height: height,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xFF2563EB),
          foregroundColor: Colors.white,
          elevation:0,
          shape:RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: onPressed,
        child:Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(text,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            if(icon !=null)
            SizedBox(width: 8),
            if(icon !=null)
            Icon(icon,size:20),
          ],
        ),
      ),
    );
  }
}