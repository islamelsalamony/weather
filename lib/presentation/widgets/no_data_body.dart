import 'package:flutter/material.dart';

class NoDataBody extends StatelessWidget {
  const NoDataBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("There is no weather data " , style: TextStyle(fontSize: 23),),
          Text("START SEARCHING NOW" , style: TextStyle(fontSize: 25),),
      
        ],
      
      ),
    );
  }
}
