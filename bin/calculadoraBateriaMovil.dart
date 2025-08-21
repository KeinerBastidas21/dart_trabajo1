import 'dart:io';

void main() {
  stdout.write("Ingrese el porcentaje actual de batería (0-100): ");
  double porcentaje = double.parse(stdin.readLineSync()!);

  stdout.write("Ingrese las horas de uso promedio diario: ");
  double horasDiarias = double.parse(stdin.readLineSync()!);


  double horasRestantes = (porcentaje / 100) * horasDiarias;
  print("\nHoras de uso restantes: ${horasRestantes.toStringAsFixed(2)} horas");


  print("\nSeleccione un modo de ahorro de energía:");
  print("1. Modo ahorro bajo (+10% duración)");
  print("2. Modo ahorro medio (+20% duración)");
  print("3. Modo ahorro alto (+30% duración)");
  stdout.write("Opción: ");
  int opcion = int.parse(stdin.readLineSync()!);

  double factorAhorro = 0.0;
  if (opcion == 1) factorAhorro = 0.10;
  else if (opcion == 2) factorAhorro = 0.20;
  else if (opcion == 3) factorAhorro = 0.30;


  double horasConAhorro = horasRestantes * (1 + factorAhorro);
  print("\nCon el modo de ahorro seleccionado, la batería durará aproximadamente ${horasConAhorro.toStringAsFixed(2)} horas.");
}
