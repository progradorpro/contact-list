// Algoritmo 5: serie de Fibonacci (1 1 2 3 5 8 13 ...) hasta un valor <= 100.
import 'dart:io';

/// Genera los términos de la serie de Fibonacci hasta un límite.
class SerieFibonacci {
  final int limite;

  SerieFibonacci({required this.limite});

  /// Devuelve los términos menores o iguales al límite.
  List<int> generar() {
    final terminos = <int>[];
    var anterior = 1;
    var actual = 1;
    while (anterior <= limite) {
      terminos.add(anterior);
      final siguiente = anterior + actual;
      anterior = actual;
      actual = siguiente;
    }
    return terminos;
  }
}

void main() {
  const limite = 100;
  final serie = SerieFibonacci(limite: limite);
  final terminos = serie.generar();

  print('=== Serie de Fibonacci hasta $limite ===');
  stdout.writeln(terminos.join(' '));
  print('Cantidad de términos: ${terminos.length}');
}
