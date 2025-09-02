import 'dart:io';

// Clase base
class Transporte {
  String nombre;
  double tarifaBase; // tarifa por kilómetro

  Transporte(this.nombre, this.tarifaBase);

  double calcularCosto(double distancia) {
    return tarifaBase * distancia;
  }
}

// Clases específicas
class Bus extends Transporte {
  Bus() : super("Bus", 0.50); // 0.50 por km
}

class Metro extends Transporte {
  Metro() : super("Metro", 0.60); // 0.60 por km
}

class Taxi extends Transporte {
  Taxi() : super("Taxi", 1.20); // 1.20 por km
}

class AppMovil extends Transporte {
  AppMovil() : super("Aplicación Móvil", 1.00); // 1.00 por km
}

void main() {
  // Lista de transportes disponibles
  List<Transporte> transportes = [Bus(), Metro(), Taxi(), AppMovil()];

  print(" Calculadora de costo de transporte urbano");
  stdout.write("Ingrese la distancia recorrida en km: ");
  double distancia = double.tryParse(stdin.readLineSync()!) ?? 0;

  print("\n Costo estimado por medio de transporte:");
  for (var transporte in transportes) {
    double costo = transporte.calcularCosto(distancia);
    print("${transporte.nombre}: \$${costo.toStringAsFixed(2)}");
  }
}