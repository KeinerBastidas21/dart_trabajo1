import 'dart:io';

void main() {
  List<Map<String, dynamic>> gastos = [];
  List<String> categorias = ["Comida", "Transporte", "Entretenimiento", "Servicios"];

  print(" CONTROL DE GASTOS MENSUAL");

  while (true) {
    print("\nSeleccione una categoría para registrar el gasto:");
    for (int i = 0; i < categorias.length; i++) {
      print("${i + 1}. ${categorias[i]}");
    }
    print("5. Ver reporte y salir");

    stdout.write("Opción: ");
    int opcion = int.tryParse(stdin.readLineSync()!) ?? 0;

    if (opcion >= 1 && opcion <= 4) {
      stdout.write("Ingrese el monto del gasto: ");
      double monto = double.tryParse(stdin.readLineSync()!) ?? 0;

      gastos.add({
        "categoria": categorias[opcion - 1],
        "monto": monto
      });

      print(" Gasto registrado en ${categorias[opcion - 1]}: \$${monto.toStringAsFixed(2)}");
    } else if (opcion == 5) {
      generarReporte(gastos, categorias);
      break;
    } else {
      print("⚠ Opción inválida, intente de nuevo.");
    }
  }
}

void generarReporte(List<Map<String, dynamic>> gastos, List<String> categorias) {
  print("\n REPORTE MENSUAL DE GASTOS");

  double gastoTotal = 0;
  for (var categoria in categorias) {
    double totalCategoria = gastos
        .where((g) => g["categoria"] == categoria)
        .fold(0.0, (sum, g) => sum + g["monto"]);

    print("$categoria: \$${totalCategoria.toStringAsFixed(2)}");
    gastoTotal += totalCategoria;
  }

  print("\n Gasto Total del Mes: \$${gastoTotal.toStringAsFixed(2)}");
}