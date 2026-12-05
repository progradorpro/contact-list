// Ejercicio de entrenamiento: validar si una persona es mayor de edad.
import 'dart:io';

/// Representa a una persona con su nombre y su edad.
class Persona {
  final String nombre;
  final int edad;

  static const int edadMinimaAdulto = 18;

  Persona({required this.nombre, required this.edad});

  /// Devuelve true si la persona tiene 18 años o más.
  bool esMayorDeEdad() => edad >= edadMinimaAdulto;

  /// Muestra el resultado de la validación junto con los datos.
  void mostrarResultado() {
    final resultado = esMayorDeEdad() ? 'es MAYOR de edad' : 'es MENOR de edad';
    print('\n--- Resultado ---');
    print('Nombre: $nombre');
    print('Edad: $edad años');
    print('$nombre $resultado.');
  }
}

/// Pide un texto hasta que el usuario escriba algo que no esté vacío.
String leerTextoNoVacio(String mensaje) {
  while (true) {
    stdout.write(mensaje);
    final entrada = stdin.readLineSync()?.trim() ?? '';
    if (entrada.isNotEmpty) return entrada;
    print('El dato no puede estar vacío. Intente de nuevo.');
  }
}

/// Pide una edad válida: número entero entre 0 y 130.
int leerEdad(String mensaje) {
  while (true) {
    final entrada = leerTextoNoVacio(mensaje);
    final edad = int.tryParse(entrada);
    if (edad != null && edad >= 0 && edad <= 130) return edad;
    print('Edad no válida. Ingrese un número entero entre 0 y 130.');
  }
}

void main() {
  print('=== Validación de mayoría de edad ===');
  final nombre = leerTextoNoVacio('Ingrese su nombre: ');
  final edad = leerEdad('Ingrese su edad: ');

  final persona = Persona(nombre: nombre, edad: edad);
  persona.mostrarResultado();
}
