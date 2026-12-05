// Algoritmo 4: conversión de temperatura de un horno de °C a °F.
// Fórmula: F = (C * 1.8) + 32
import 'dart:io';

/// Horno que conoce su temperatura en grados Celsius.
class Horno {
  final double temperaturaCelsius;

  Horno({required this.temperaturaCelsius});

  /// Convierte la temperatura a grados Fahrenheit.
  double aFahrenheit() => (temperaturaCelsius * 1.8) + 32;
}

double leerTemperatura(String mensaje) {
  while (true) {
    stdout.write(mensaje);
    final entrada = stdin.readLineSync()?.trim() ?? '';
    if (entrada.isEmpty) {
      print('El dato no puede estar vacío.');
      continue;
    }
    final numero = double.tryParse(entrada.replaceAll(',', '.'));
    // -273.15 °C es el cero absoluto: no existe una temperatura menor.
    if (numero != null && numero >= -273.15) return numero;
    print('Valor no válido. Ingrese una temperatura numérica (>= -273.15).');
  }
}

void main() {
  print('=== Conversor de temperatura del horno ===');
  final celsius = leerTemperatura('Temperatura en °C: ');

  final horno = Horno(temperaturaCelsius: celsius);
  print('\nF = ($celsius * 1.8) + 32');
  print('$celsius °C equivalen a ${horno.aFahrenheit().toStringAsFixed(2)} °F');
}
