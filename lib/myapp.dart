import 'package:api_practice/userid_api.dart';
import 'package:flutter/material.dart';

import 'crud/crudHome.dart';
import 'ex.dart';
import 'galleryApi.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'API', home: CrudHomePage());
  }
}
