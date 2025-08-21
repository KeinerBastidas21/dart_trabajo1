import 'dart:io';

void main() {
  List<Map<String, String>> contactos = [];


  for (int i = 0; i < 5; i++) {
    print("\nIngrese los datos del contacto ${i + 1}:");

    stdout.write("Nombre: ");
    String nombre = stdin.readLineSync()!;

    stdout.write("Teléfono: ");
    String telefono = stdin.readLineSync()!;

    stdout.write("Email: ");
    String email = stdin.readLineSync()!;

    contactos.add({
      "nombre": nombre,
      "telefono": telefono,
      "email": email
    });
  }


  print("\nLista de contactos:");
  for (var c in contactos) {
    print("Nombre: ${c['nombre']}, Teléfono: ${c['telefono']}, Email: ${c['email']}");
  }


  stdout.write("\nIngrese un nombre para buscar: ");
  String nombreBuscar = stdin.readLineSync()!;
  bool encontrado = false;

  for (var c in contactos) {
    if (c['nombre']!.toLowerCase() == nombreBuscar.toLowerCase()) {
      print("Contacto encontrado: ${c['nombre']}, Teléfono: ${c['telefono']}, Email: ${c['email']}");
      encontrado = true;
      break;
    }
  }

  if (!encontrado) {
    print("Contacto no encontrado.");
  }


  print("\nTotal de contactos registrados: ${contactos.length}");
}
