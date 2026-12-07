class Mascota {
  String nombre;
  String especie;
  int edad; 
  Mascota({required this.nombre, required this.especie, 
    this.edad = 0,
  });
  void mostrar(){print("hola ,mi nombe es $nombre soy $especie y tengo$edad años");
    }
  }
