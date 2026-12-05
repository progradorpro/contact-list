// Algoritmo 3: hipotenusa de un triángulo rectángulo.
// Fórmula: H = raíz cuadrada(a² + b²)
import 'dart:io';
import 'dart:math';

/// Triángulo rectángulo definido por sus dos catetos.
class TrianguloRectangulo {
  final double catetoA;
  final double catetoB;

  TrianguloRectangulo({required this.catetoA, required this.catetoB});

  /// Calcula la hipotenusa usando sqrt y pow de dart:math.
  double calcularHipotenusa() => sqrt(pow(catetoA, 2) + pow(catetoB, 2));
}

double leerLado(String mensaje) {
  while (true) {
    stdout.write(mensaje);
    final entrada = stdin.readLineSync()?.trim() ?? '';
    if (entrada.isEmpty) {
      print('El dato no puede estar vacío.');
      continue;
    }
    final numero = double.tryParse(entrada.replaceAll(',', '.'));
    if (numero != null && numero > 0) return numero;
    print('Valor no válido. El lado debe ser un número mayor que 0.');
  }
}

void main() {
  print('=== Hipotenusa de un triángulo rectángulo ===');
  final a = leerLado('Cateto a: ');
  final b = leerLado('Cateto b: ');

  final triangulo = TrianguloRectangulo(catetoA: a, catetoB: b);
  print('\nH = √($a² + $b²)');
  print('Hipotenusa: ${triangulo.calcularHipotenusa().toStringAsFixed(2)}');
}
