class Vehiculo {
  final String marca;
  final String modelo;
  final int anio;
  final double precio;
  Vehiculo()
      : marca = "Desconocida",
        modelo = "Genérico",
        anio = 2024,
        precio = 0.0;
  Vehiculo.parametrizado(this.marca, this.modelo, this.anio, {this.precio = 0.0});
  Vehiculo.economico(this.marca, this.modelo)
      : anio = 2026,
        precio = 12000.0;
  Vehiculo.autoDeLujo(String marca, String modelo)
      : this.parametrizado(marca, modelo, 2026, precio: 75000.0);
  const Vehiculo.estandarConst(this.marca, this.modelo, this.anio, this.precio);
  factory Vehiculo.crearPorTipo(String tipo) {
    if (tipo == 'deportivo') {
      return Vehiculo.parametrizado('Ferrari', 'Spider', 2026, precio: 150000.0);
    } else if (tipo == 'familiar') {
      return Vehiculo.parametrizado('Toyota', 'Corolla', 2025, precio: 25000.0);
    } else {
      return Vehiculo();
    }
  }

  void mostrarDetalles() {
    print("Vehículo: $marca $modelo | Año: $anio | Precio: \$$precio");
  }
}

void main() {
  print("--- PRUEBAS DE CONSTRUCTORES EN DART ---");
  var v1 = Vehiculo();
  v1.mostrarDetalles();
  var v2 = Vehiculo.parametrizado("Chevrolet", "Sail", 2022, precio: 14000.0);
  v2.mostrarDetalles();
  var v3 = Vehiculo.economico("Nissan", "Versa");
  v3.mostrarDetalles();
  var v4 = Vehiculo.autoDeLujo("Tesla", "Model S");
  v4.mostrarDetalles();
  const v5 = Vehiculo.estandarConst("Kia", "Rio", 2024, 18000.0);
  v5.mostrarDetalles();
  var v6 = Vehiculo.crearPorTipo("deportivo");
  v6.mostrarDetalles();
}