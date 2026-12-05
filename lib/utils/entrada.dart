import 'dart:io';

/// Lee una línea de la consola y le quita los espacios de los extremos.
String leerLinea(String mensaje) {
  stdout.write(mensaje);
  return stdin.readLineSync()?.trim() ?? '';
}

/// Pide un texto hasta que el usuario escriba algo que no esté vacío.
String leerTextoObligatorio(String mensaje) {
  while (true) {
    final texto = leerLinea(mensaje);
    if (texto.isNotEmpty) return texto;
    print('Este campo es obligatorio.');
  }
}

/// Pide un teléfono que solo tenga números (de 7 a 15 dígitos).
String leerTelefono(String mensaje) {
  final soloDigitos = RegExp(r'^\d{7,15}$');
  while (true) {
    final telefono = leerTextoObligatorio(mensaje);
    if (soloDigitos.hasMatch(telefono)) return telefono;
    print('Teléfono no válido: use solo números (7 a 15 dígitos).');
  }
}

/// Pide un correo opcional. Si se escribe algo, debe tener formato válido.
String leerCorreoOpcional(String mensaje) {
  final formato = RegExp(r'^[\w.+-]+@[\w-]+\.[\w.-]+$');
  while (true) {
    final correo = leerLinea(mensaje);
    if (correo.isEmpty || formato.hasMatch(correo)) return correo;
    print('Correo no válido. Ejemplo: nombre@correo.com (o deje vacío).');
  }
}
