import 'dart:io';

void main() {
  while (true) {
    print("\nConversor de Unidades");
    print("1. Temperatura (Celsius ↔ Fahrenheit)");
    print("2. Distancia (Metros ↔ Kilómetros ↔ Millas)");
    print("3. Peso (Gramos ↔ Kilogramos ↔ Libras)");
    print("4. Almacenamiento (KB ↔ MB ↔ GB)");
    print("5. Salir");
    stdout.write("Seleccione una opción: ");

    int opcion = int.tryParse(stdin.readLineSync()!) ?? 0;

    switch (opcion) {
      case 1:
        temperatura();
        break;
      case 2:
        distancia();
        break;
      case 3:
        peso();
        break;
      case 4:
        almacenamiento();
        break;
      case 5:
        print("Saliendo...");
        return;
      default:
        print("Opción inválida, intente de nuevo.");
    }
  }
}

// Conversor de temperatura
void temperatura() {
  stdout.write("Ingrese temperatura en Celsius: ");
  double celsius = double.parse(stdin.readLineSync()!);
  double fahrenheit = (celsius * 9 / 5) + 32;
  print("$celsius °C = ${fahrenheit.toStringAsFixed(2)} °F");

  stdout.write("Ingrese temperatura en Fahrenheit: ");
  fahrenheit = double.parse(stdin.readLineSync()!);
  celsius = (fahrenheit - 32) * 5 / 9;
  print("$fahrenheit °F = ${celsius.toStringAsFixed(2)} °C");
}

// Conversor de distancia
void distancia() {
  stdout.write("Ingrese distancia en metros: ");
  double metros = double.parse(stdin.readLineSync()!);
  double kilometros = metros / 1000;
  double millas = metros / 1609.34;
  print("$metros m = ${kilometros.toStringAsFixed(3)} km = ${millas.toStringAsFixed(3)} millas");
}

// Conversor de peso
void peso() {
  stdout.write("Ingrese peso en gramos: ");
  double gramos = double.parse(stdin.readLineSync()!);
  double kilogramos = gramos / 1000;
  double libras = gramos / 453.592;
  print("$gramos g = ${kilogramos.toStringAsFixed(3)} kg = ${libras.toStringAsFixed(3)} lb");
}

// Conversor de almacenamiento
void almacenamiento() {
  stdout.write("Ingrese almacenamiento en KB: ");
  double kb = double.parse(stdin.readLineSync()!);
  double mb = kb / 1024;
  double gb = kb / (1024 * 1024);
  print("$kb KB = ${mb.toStringAsFixed(3)} MB = ${gb.toStringAsFixed(6)} GB");
}
