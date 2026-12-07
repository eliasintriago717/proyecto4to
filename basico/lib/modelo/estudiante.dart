import 'persona.dart';

class Estudiante extends Persona {
  String asignatura;
  double nota1;
  double nota2;
  double nota3;

  // Constructor corregido usando la forma tradicional con : super(nombre)
  Estudiante(
    String nombre, 
    this.asignatura,
    this.nota1,
    this.nota2,
    this.nota3,
  ) : super(nombre);

  double calcularPromedio() {
    return (nota1 + nota2 + nota3) / 3;
  }

  void mostrarDatos() {
    print("--- Datos del Estudiante ---");
    print("Nombre: $nombre");
    print("Asignatura: $asignatura");
    print("Notas: $nota1, $nota2, $nota3");
    print("Promedio final: ${calcularPromedio().toStringAsFixed(2)}");
    print("----------------------------");
  }
}