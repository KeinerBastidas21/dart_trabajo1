import 'dart:io';

class Estudiante {
  String nombre;
  String id;
  List<double> calificaciones;

  Estudiante(this.nombre, this.id, this.calificaciones);

  double calcularPromedio() {
    if (calificaciones.isEmpty) return 0.0;
    return calificaciones.reduce((a, b) => a + b) / calificaciones.length;
  }

  bool aprobo() {
    return calcularPromedio() >= 3.0;
  }

  void reporteNotas() {
    print("\n REPORTE DEL ESTUDIANTE");
    print("Nombre: $nombre");
    print("ID: $id");
    print("Calificaciones: ${calificaciones.join(", ")}");
    print("Promedio: ${calcularPromedio().toStringAsFixed(2)}");
    print("Estado: ${aprobo() ? " Aprobado" : " Reprobado"}");
  }
}

void main() {
  List<Estudiante> estudiantes = [];

  print(" SISTEMA DE GESTIÓN DE ESTUDIANTES");

  while (true) {
    print("\n1. Registrar estudiante");
    print("2. Ver reportes de todos");
    print("3. Ver estadísticas del grupo");
    print("4. Salir");

    stdout.write("Seleccione una opción: ");
    int opcion = int.tryParse(stdin.readLineSync()!) ?? 0;

    if (opcion == 1) {
      stdout.write("Nombre: ");
      String nombre = stdin.readLineSync()!;

      stdout.write("ID: ");
      String id = stdin.readLineSync()!;

      List<double> calificaciones = [];
      while (true) {
        stdout.write("Ingrese calificación (o -1 para terminar): ");
        double nota = double.tryParse(stdin.readLineSync()!) ?? -1;
        if (nota == -1) break;
        calificaciones.add(nota);
      }

      estudiantes.add(Estudiante(nombre, id, calificaciones));
      print(" Estudiante registrado con éxito.");

    } else if (opcion == 2) {
      for (var est in estudiantes) {
        est.reporteNotas();
      }

    } else if (opcion == 3) {
      generarEstadisticas(estudiantes);

    } else if (opcion == 4) {
      print(" Saliendo del sistema...");
      break;

    } else {
      print(" Opción inválida, intente de nuevo.");
    }
  }
}

void generarEstadisticas(List<Estudiante> estudiantes) {
  if (estudiantes.isEmpty) {
    print(" No hay estudiantes registrados.");
    return;
  }

  double promedioGrupo = estudiantes
      .map((e) => e.calcularPromedio())
      .reduce((a, b) => a + b) / estudiantes.length;

  int aprobados = estudiantes.where((e) => e.aprobo()).length;
  int reprobados = estudiantes.length - aprobados;

  print("\n ESTADÍSTICAS DEL GRUPO");
  print("Cantidad de estudiantes: ${estudiantes.length}");
  print("Promedio del grupo: ${promedioGrupo.toStringAsFixed(2)}");
  print("Aprobados: $aprobados");
  print("Reprobados: $reprobados");
}