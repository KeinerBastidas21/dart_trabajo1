import 'dart:io';

void main() {
  print("Registro de Usuario con Validaciones");

  stdout.write("Ingrese nombre de usuario: ");
  String username = stdin.readLineSync()!;


  String password;
  while (true) {
    stdout.write("Ingrese contraseña (mínimo 8 caracteres): ");
    password = stdin.readLineSync()!;
    if (password.length >= 8) break;
    print("La contraseña debe tener al menos 8 caracteres.");
  }

  
  String email;
  while (true) {
    stdout.write("Ingrese email: ");
    email = stdin.readLineSync()!;
    if (email.contains("@")) break;
    print("El email debe contener '@'.");
  }

  
  int edad;
  while (true) {
    stdout.write("Ingrese edad: ");
    edad = int.tryParse(stdin.readLineSync()!) ?? 0;
    if (edad > 13) break;
    print("Debe ser mayor de 13 años.");
  }

  
  String telefono;
  while (true) {
    stdout.write("Ingrese número de teléfono (10 dígitos): ");
    telefono = stdin.readLineSync()!;
    if (telefono.length == 10 && int.tryParse(telefono) != null) break;
    print("El teléfono debe tener 10 dígitos numéricos.");
  }

  
  print("\nUsuario registrado exitosamente:");
  print("Nombre de usuario: $username");
  print("Email: $email");
  print("Edad: $edad");
  print("Teléfono: $telefono");
}
