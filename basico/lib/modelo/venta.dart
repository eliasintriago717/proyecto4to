class Venta {
  String nombre;
  double precio;
  int cantidad;
  double total;
  Venta(this.nombre, this.precio, this.cantidad)
      : total = precio * cantidad;
  Venta.soloNombre(this.nombre)
      : precio = 0.0,
        cantidad = 0,
        total = 0.0;

  void mostrar() {
    print("Producto: $nombre, Precio: \$$precio, Cantidad: $cantidad, Total: \$$total");
  }
}