/// Modelo que representa un contacto de la agenda.
class Contacto {
  String nombre;
  String telefono;
  String correo;

  Contacto(this.nombre, this.telefono, {this.correo = ''});

  /// Texto con los datos del contacto, listo para imprimir.
  String detalle() {
    final correoTexto = correo.isEmpty ? 'sin correo' : correo;
    return '$nombre | Tel: $telefono | Correo: $correoTexto';
  }
}
