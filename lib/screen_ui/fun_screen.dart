import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class FunScreen extends StatelessWidget {
  const FunScreen({super.key});

  @override
  Widget build(BuildContext context) {
    
    final screenWidth = MediaQuery.of(context).size.width;
    final scale = screenWidth / 375;
    
    return Scaffold(backgroundColor: Color(0xFFFFFFFF),
      appBar: AppBar(
        backgroundColor: Colors.transparent, 
          automaticallyImplyLeading: false,
            title: Padding(padding: EdgeInsets.only(
              left: 0 * scale
            ),
          child: Row(children: [
          GestureDetector(onTap: () {Navigator.pop(context);
        },
      child: Icon(
        Icons.arrow_back, 
          size: 28 * scale,
            color: Color(0xFF626E97))
          ),
        SizedBox(width: 108 * scale), 
          Text('Settings', 
            style: TextStyle(
              fontFamily: 'InterMedium', 
                fontSize: 18 * scale, 
                  color: Color(0xFF353C54) 
                )
              )
            ])
          )
        ),
      body: Center(
        child: Column(mainAxisAlignment: .center,
          children: [Lottie.asset('assets/animations/blue_loading.json', 
            width: 140 * scale, height: 140 * scale
          ),
        Text('We Are On The Way', 
          style: TextStyle(
            fontFamily: 'InterSemiBold', 
              fontSize: 18 * scale, 
                color: Color(0xFF353C54)
              )
            )
          ])
        )
      );
  }
}