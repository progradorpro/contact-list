import '../contact.dart';
import '../utils/entrada.dart';

/// Opción 1: pide los datos de un contacto nuevo y lo guarda en la agenda.
void agregarContacto(List<Contacto> agenda) {
  print('\n--- Agregar contacto ---');
  final nombre = leerTextoObligatorio('Nombre: ');

  final repetido = agenda.any(
    (c) => c.nombre.toLowerCase() == nombre.toLowerCase(),
  );
  if (repetido) {
    print('Ya existe un contacto con el nombre "$nombre".');
    return;
  }

  final telefono = leerTelefono('Teléfono: ');
  final correo = leerCorreoOpcional('Correo (opcional): ');

  agenda.add(Contacto(nombre, telefono, correo: correo));
  print('Contacto "$nombre" agregado correctamente.');
}
