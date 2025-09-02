import 'dart:io';

class Servicio {
  String nombre;
  String direccion;
  double calificacion;

  Servicio(this.nombre, this.direccion, this.calificacion);

  void mostrarInfo() {
    print(" $nombre | Dirección: $direccion |  ${calificacion.toStringAsFixed(1)}");
  }
}

void main() {
  // Listas de servicios
  List<Servicio> restaurantes = [
    Servicio("La Parrilla", "Av. Central 123", 4.5),
    Servicio("Pizza Express", "Calle Norte 45", 4.2),
    Servicio("Comedor Popular", "Calle Sur 89", 3.8),
  ];

  List<Servicio> farmacias = [
    Servicio("Farmacia Salud", "Av. Salud 10", 4.7),
    Servicio("Botica Central", "Calle Mayor 55", 4.3),
    Servicio("Farmacia Económica", "Av. Comercio 88", 3.9),
  ];

  List<Servicio> cajeros = [
    Servicio("Cajero Banco Uno", "Av. Bancos 101", 4.0),
    Servicio("Cajero Banco Dos", "Calle Oro 56", 3.5),
    Servicio("Cajero Banco Tres", "Plaza Centro 12", 4.1),
  ];

  print(" SIMULADOR DE SERVICIOS CERCANOS");

  while (true) {
    print("\nSeleccione el tipo de servicio:");
    print("1. Restaurantes");
    print("2. Farmacias");
    print("3. Cajeros");
    print("4. Salir");

    stdout.write("Opción: ");
    int opcion = int.tryParse(stdin.readLineSync()!) ?? 0;

    if (opcion == 1) {
      buscarMejorCalificado(restaurantes, "Restaurantes");
    } else if (opcion == 2) {
      buscarMejorCalificado(farmacias, "Farmacias");
    } else if (opcion == 3) {
      buscarMejorCalificado(cajeros, "Cajeros");
    } else if (opcion == 4) {
      print(" Saliendo de la aplicación...");
      break;
    } else {
      print("⚠ Opción inválida. Intente nuevamente.");
    }
  }
}

void buscarMejorCalificado(List<Servicio> lista, String tipo) {
  print("\n Lista de $tipo cercanos:");
  lista.forEach((servicio) => servicio.mostrarInfo());

  // Encontrar el mejor calificado
  Servicio mejor = lista.reduce(
      (actual, siguiente) => actual.calificacion > siguiente.calificacion ? actual : siguiente);

  print("\n Mejor calificado en $tipo:");
  mejor.mostrarInfo();
}