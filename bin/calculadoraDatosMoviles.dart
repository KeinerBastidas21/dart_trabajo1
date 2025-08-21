import 'dart:io';

void main() {
  stdout.write('Ingrese la cantidad de datos consumidos en MB durante una semana: ');
  double consumoSemana = double.parse(stdin.readLineSync()!);

  double promedioDiario = consumoSemana / 7;
  print('Promedio diario de consumo: ${promedioDiario.toStringAsFixed(2)} MB');

  double limiteMensual = 2048;

  double consumoMensualEstimado = promedioDiario * 30;

  if (consumoMensualEstimado > limiteMensual) {
    print('⚠ Advertencia: Excederá el plan de 2 GB mensuales.');
  } else {
    print('✓ Está dentro del límite de 2 GB mensuales.');
  }

  double diasRestantes = limiteMensual / promedioDiario;
  print('Con este consumo, le quedarían aproximadamente ${diasRestantes.toStringAsFixed(0)} días de datos.');
}
