import '../contact.dart';
import '../utils/entrada.dart';

/// Opción 3: busca contactos cuyo nombre o teléfono contenga el texto dado.
void buscarContacto(List<Contacto> agenda) {
  if (agenda.isEmpty) {
    print('La agenda está vacía, no hay nada que buscar.');
    return;
  }

  final termino = leerTextoObligatorio('Nombre o teléfono a buscar: ')
      .toLowerCase();

  final resultados = agenda
      .where((c) =>
          c.nombre.toLowerCase().contains(termino) ||
          c.telefono.contains(termino))
      .toList();

  if (resultados.isEmpty) {
    print('No se encontraron contactos con "$termino".');
    return;
  }

  print('\n--- Resultados (${resultados.length}) ---');
  for (final contacto in resultados) {
    print('- ${contacto.detalle()}');
  }
}

/// Opción 4: elimina un contacto según su número en la lista.
void eliminarContacto(List<Contacto> agenda) {
  if (agenda.isEmpty) {
    print('La agenda está vacía, no hay nada que eliminar.');
    return;
  }

  for (var i = 0; i < agenda.length; i++) {
    print('${i + 1}. ${agenda[i].nombre}');
  }

  final entrada = leerTextoObligatorio('Número del contacto a eliminar: ');
  final numero = int.tryParse(entrada);

  if (numero == null || numero < 1 || numero > agenda.length) {
    print('Número fuera de rango. Debe estar entre 1 y ${agenda.length}.');
    return;
  }

  final eliminado = agenda.removeAt(numero - 1);
  print('Contacto "${eliminado.nombre}" eliminado.');
}
