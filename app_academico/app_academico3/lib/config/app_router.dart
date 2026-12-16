import 'package:go_router/go_router.dart';
 
import '../data/student_repository.dart';
import '../ui/home/home_screen.dart';
 
GoRouter createAppRouter(StudentRepository studentRepository) {
  return GoRouter(
    initialLocation: '/home',
    routes: [
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomeScreen(),
      ),
    ],
  );
}
