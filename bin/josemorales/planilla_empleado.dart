// Algoritmo 2: planilla de pago mensual de un empleado.
// Total devengado = horas laboradas * tarifa por hora
import 'dart:io';

/// Empleado con sus horas trabajadas en el mes y su tarifa por hora.
class Empleado {
  final String nombre;
  final double horasLaboradas;
  final double tarifaPorHora;

  Empleado({
    required this.nombre,
    required this.horasLaboradas,
    required this.tarifaPorHora,
  });

  /// Total devengado en el mes.
  double calcularTotalDevengado() => horasLaboradas * tarifaPorHora;

  /// Imprime la planilla del empleado.
  void imprimirPlanilla() {
    print('\n========= PLANILLA =========');
    print('Empleado:          $nombre');
    print('Horas laboradas:   $horasLaboradas');
    print('Tarifa por hora:   \$${tarifaPorHora.toStringAsFixed(2)}');
    print('Total devengado:   \$${calcularTotalDevengado().toStringAsFixed(2)}');
    print('============================');
  }
}

String leerTextoNoVacio(String mensaje) {
  while (true) {
    stdout.write(mensaje);
    final entrada = stdin.readLineSync()?.trim() ?? '';
    if (entrada.isNotEmpty) return entrada;
    print('El dato no puede estar vacío.');
  }
}

double leerNumeroPositivo(String mensaje) {
  while (true) {
    final entrada = leerTextoNoVacio(mensaje);
    final numero = double.tryParse(entrada.replaceAll(',', '.'));
    if (numero != null && numero >= 0) return numero;
    print('Valor no válido. Ingrese un número mayor o igual a 0.');
  }
}

void main() {
  print('=== Planilla de empleado ===');
  final nombre = leerTextoNoVacio('Nombre del empleado: ');
  final horas = leerNumeroPositivo('Horas laboradas en el mes: ');
  final tarifa = leerNumeroPositivo('Tarifa por hora: ');

  final empleado = Empleado(
    nombre: nombre,
    horasLaboradas: horas,
    tarifaPorHora: tarifa,
  );
  empleado.imprimirPlanilla();
}
