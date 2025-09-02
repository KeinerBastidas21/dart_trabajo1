import 'dart:io';

class UsuarioMovil {
  String nombre;
  String biografia;
  int seguidores;
  int publicaciones;
  DateTime fechaRegistro;

  UsuarioMovil(
      this.nombre, this.biografia, this.seguidores, this.publicaciones, this.fechaRegistro);

  // Actualizar nombre o biografía
  void actualizarPerfil({String? nuevoNombre, String? nuevaBiografia}) {
    if (nuevoNombre != null && nuevoNombre.isNotEmpty) {
      nombre = nuevoNombre;
      print(" Nombre actualizado.");
    }
    if (nuevaBiografia != null && nuevaBiografia.isNotEmpty) {
      biografia = nuevaBiografia;
      print(" Biografía actualizada.");
    }
  }

  // Incrementar seguidores
  void incrementarSeguidores(int cantidad) {
    if (cantidad > 0) {
      seguidores += cantidad;
      print(" Ganaste $cantidad seguidores.");
    }
  }

  // Agregar publicación
  void agregarPublicacion() {
    publicaciones++;
    print(" Publicación agregada.");
  }

  // Generar estadísticas
  void mostrarEstadisticas() {
    Duration tiempoEnRed = DateTime.now().difference(fechaRegistro);
    print("\n ESTADÍSTICAS DEL USUARIO");
    print(" Nombre: $nombre");
    print(" Biografía: $biografia");
    print(" Seguidores: $seguidores");
    print(" Publicaciones: $publicaciones");
    print(" Tiempo en la red: ${tiempoEnRed.inDays} días");
  }
}

void main() {
  // Crear usuario inicial
  UsuarioMovil usuario = UsuarioMovil(
    "Carlos Pérez",
    "Amante de la tecnología",
    120,
    15,
    DateTime(2024, 5, 10),
  );

  while (true) {
    print("\n MENÚ DE RED SOCIAL");
    print("1. Ver estadísticas del usuario");
    print("2. Actualizar perfil");
    print("3. Incrementar seguidores");
    print("4. Agregar publicación");
    print("5. Salir");

    stdout.write("Seleccione una opción: ");
    int opcion = int.tryParse(stdin.readLineSync()!) ?? 0;

    switch (opcion) {
      case 1:
        usuario.mostrarEstadisticas();
        break;
      case 2:
        stdout.write("Ingrese nuevo nombre (o deje en blanco): ");
        String nuevoNombre = stdin.readLineSync()!;
        stdout.write("Ingrese nueva biografía (o deje en blanco): ");
        String nuevaBio = stdin.readLineSync()!;
        usuario.actualizarPerfil(
          nuevoNombre: nuevoNombre.isNotEmpty ? nuevoNombre : null,
          nuevaBiografia: nuevaBio.isNotEmpty ? nuevaBio : null,
        );
        break;
      case 3:
        stdout.write("Ingrese cantidad de nuevos seguidores: ");
        int nuevosSeguidores = int.tryParse(stdin.readLineSync()!) ?? 0;
        usuario.incrementarSeguidores(nuevosSeguidores);
        break;
      case 4:
        usuario.agregarPublicacion();
        break;
      case 5:
        print(" Cerrando la aplicación...");
        return;
      default:
        print(" Opción inválida.");
    }
  }
}