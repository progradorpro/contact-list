import '../contact.dart';

/// Opción 2: muestra todos los contactos de la agenda con su número.
void listarContactos(List<Contacto> agenda) {
  if (agenda.isEmpty) {
    print('La agenda está vacía.');
    return;
  }

  print('\n--- Contactos (${agenda.length}) ---');
  for (var i = 0; i < agenda.length; i++) {
    print('${i + 1}. ${agenda[i].detalle()}');
  }
}
