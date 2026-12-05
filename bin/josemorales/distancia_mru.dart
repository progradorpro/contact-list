// Algoritmo 1: distancia recorrida en un Movimiento Rectilíneo Uniforme (MRU).
// Fórmula: D = V * T
import 'dart:io';

/// Automóvil que se mueve con velocidad constante (MRU).
class Automovil {
  final double velocidad; // metros por segundo (m/s)
  final double tiempo; // segundos (s)

  Automovil({required this.velocidad, required this.tiempo});

  /// Calcula la distancia recorrida en metros.
  double calcularDistancia() => velocidad * tiempo;
}

/// Pide un número decimal mayor o igual a cero.
double leerNumeroPositivo(String mensaje) {
  while (true) {
    stdout.write(mensaje);
    final entrada = stdin.readLineSync()?.trim() ?? '';
    if (entrada.isEmpty) {
      print('El dato no puede estar vacío.');
      continue;
    }
    final numero = double.tryParse(entrada.replaceAll(',', '.'));
    if (numero != null && numero >= 0) return numero;
    print('Valor no válido. Ingrese un número mayor o igual a 0.');
  }
}

void main() {
  print('=== Distancia recorrida (MRU) ===');
  final velocidad = leerNumeroPositivo('Velocidad del automóvil (m/s): ');
  final tiempo = leerNumeroPositivo('Tiempo de recorrido (s): ');

  final automovil = Automovil(velocidad: velocidad, tiempo: tiempo);
  final distancia = automovil.calcularDistancia();

  print('\nD = V * T = $velocidad m/s * $tiempo s');
  print('Distancia recorrida: ${distancia.toStringAsFixed(2)} metros');
}
