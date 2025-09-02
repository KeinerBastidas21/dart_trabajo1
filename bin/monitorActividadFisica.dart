import 'dart:io';

// Clase base
abstract class Actividad {
  String nombre;
  double duracion; // en minutos
  double caloriasPorMinuto;
  double distancia; // en km

  Actividad(this.nombre, this.duracion, this.caloriasPorMinuto, this.distancia);

  double caloriasQuemadas() => duracion * caloriasPorMinuto;

  void mostrarInfo() {
    print(" $nombre - Duración: ${duracion} min | Calorías: ${caloriasQuemadas().toStringAsFixed(1)} | Distancia: ${distancia.toStringAsFixed(2)} km");
  }
}

// Clases para cada tipo de actividad
class Caminar extends Actividad {
  Caminar(double duracion, double distancia)
      : super("Caminar", duracion, 4.0, distancia);
}

class Correr extends Actividad {
  Correr(double duracion, double distancia)
      : super("Correr", duracion, 10.0, distancia);
}

class Bicicleta extends Actividad {
  Bicicleta(double duracion, double distancia)
      : super("Bicicleta", duracion, 8.0, distancia);
}

void main() {
  List<Actividad> actividadesSemana = [];
  const double objetivoCalorias = 2000; // Semanal
  const double objetivoDistancia = 20; // km semanales

  print(" REGISTRO DE ACTIVIDAD FÍSICA SEMANAL");

  while (true) {
    print("\n1. Registrar caminata");
    print("2. Registrar corrida");
    print("3. Registrar bicicleta");
    print("4. Ver estadísticas");
    print("5. Salir");

    stdout.write("Seleccione una opción: ");
    int opcion = int.tryParse(stdin.readLineSync()!) ?? 0;

    if (opcion >= 1 && opcion <= 3) {
      stdout.write("Duración (min): ");
      double duracion = double.tryParse(stdin.readLineSync()!) ?? 0;
      stdout.write("Distancia (km): ");
      double distancia = double.tryParse(stdin.readLineSync()!) ?? 0;

      if (opcion == 1) {
        actividadesSemana.add(Caminar(duracion, distancia));
      } else if (opcion == 2) {
        actividadesSemana.add(Correr(duracion, distancia));
      } else if (opcion == 3) {
        actividadesSemana.add(Bicicleta(duracion, distancia));
      }
      print(" Actividad registrada con éxito.");

    } else if (opcion == 4) {
      double totalCalorias = actividadesSemana.fold(0, (suma, act) => suma + act.caloriasQuemadas());
      double totalDistancia = actividadesSemana.fold(0, (suma, act) => suma + act.distancia);

      print("\n ESTADÍSTICAS SEMANALES:");
      actividadesSemana.forEach((act) => act.mostrarInfo());
      print("\n Calorías totales: ${totalCalorias.toStringAsFixed(1)}");
      print(" Distancia total: ${totalDistancia.toStringAsFixed(2)} km");

      print("\n Cumplimiento de objetivos:");
      print("Calorías: ${totalCalorias >= objetivoCalorias ? ' Cumplido' : ' No cumplido'}");
      print("Distancia: ${totalDistancia >= objetivoDistancia ? ' Cumplido' : ' No cumplido'}");

    } else if (opcion == 5) {
      print(" Saliendo de la aplicación...");
      break;

    } else {
      print("⚠ Opción inválida, intente nuevamente.");
    }
  }
}