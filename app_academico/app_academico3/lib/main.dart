import 'package:flutter/material.dart';
 
import 'app.dart';
import 'config/app_router.dart';
import 'data/student_repository.dart';
 
void main() {
  // Se crean UNA sola vez: el repositorio y el router
  final studentRepository = StudentRepository();
  final router = createAppRouter(studentRepository);
 
  runApp(App(router: router));
}
