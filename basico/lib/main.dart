import 'package:basico/modelo/mascota.dart';
import 'package:basico/modelo/estudiante.dart';
import 'package:basico/modelo/venta.dart';
import 'package:basico/modelo/vehiculo.dart';

void main() {
  var x = Estudiante("Elias", "Programación", 8.5, 9.0, 9.5);
  
  print(x.nombre);
  print(x.asignatura);
  print(x.nota1);
  print(x.nota2);
  print(x.nota3);
  
  print("Promedio: ${x.calcularPromedio()}");
  x.mostrarDatos();
  
  Venta v1 = Venta.soloNombre("papas");
  v1.mostrar();
  
  Venta v2 = Venta("cola", 7.0, 50);
  v2.mostrar();
  
  Mascota m = Mascota(nombre: "machete", especie: "perro", edad: 3);
  
  print("\n--- PRUEBAS DE CONSTRUCTORES DE VEHÍCULO ---");
  
  var vehiculo1 = Vehiculo();
  vehiculo1.mostrarDetalles();
  
  var vehiculo2 = Vehiculo.parametrizado("Chevrolet", "Sail", 2022, precio: 14000.0);
  vehiculo2.mostrarDetalles();
  
  var vehiculo3 = Vehiculo.economico("Nissan", "Versa");
  vehiculo3.mostrarDetalles();
  
  var vehiculo4 = Vehiculo.autoDeLujo("Tesla", "Model S");
  vehiculo4.mostrarDetalles();
  
  const vehiculo5 = Vehiculo.estandarConst("Kia", "Rio", 2024, 18000.0);
  vehiculo5.mostrarDetalles();
  
  var vehiculo6 = Vehiculo.crearPorTipo("deportivo");
  vehiculo6.mostrarDetalles();
}