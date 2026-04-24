import 'package:flutter/material.dart';

const kGeneralStyle = BoxDecoration(
    gradient: LinearGradient(colors: [
      Color.fromARGB(255, 78, 13, 151),
      Color.fromARGB(255, 107, 15, 168)

    ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight
    )
);

const ktitleStyle = TextStyle(
    color: Colors.white,
    fontSize:24
);

const kquestionStyle = TextStyle(
    fontSize: 24,
    fontWeight:FontWeight.bold,
    color: Color.fromARGB(255, 201, 153, 251)
);