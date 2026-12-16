import '../domain/student.dart';
 
// Única puerta de entrada a los datos de estudiantes.
// Hoy los datos están en memoria; más adelante vendrán de una base de datos
// o de una API, y las pantallas no tendrán que cambiar.
class StudentRepository {
  final List<Student> _students = const [
    Student(id: '1', name: 'Juan', career: 'Software', email: 'juan@uni.edu'),
    Student(id: '2', name: 'María', career: 'Software', email: 'maria@uni.edu'),
    Student(id: '3', name: 'Pedro', career: 'Redes', email: 'pedro@uni.edu'),
    Student(id: '4', name: 'Ana', career: 'Diseño', email: 'ana@uni.edu'),
    Student(id: '5', name: 'Luis', career: 'Redes', email: 'luis@uni.edu'),
  ];
 
  List<Student> getAll() => _students;
 
  Student? getById(String id) {
    for (final student in _students) {
      if (student.id == id) return student;
    }
    return null;
  }
}
