import 'dart:io';

import 'contact.dart';
import 'features/agregar_contacto.dart';
import 'features/gestion_contactos.dart';
import 'features/listar_contactos.dart';

void main() {
  List<Contacto> agenda = [];
  bool ejecutando = true;

  while (ejecutando) {
    print('\n--- Agenda de Contactos ---');
    print('1. Agregar Contacto');
    print('2. Ver Contactos');
    print('3. Buscar Contacto');
    print('4. Eliminar Contacto');
    print('5. Salir');
    stdout.write('Elige una opción: ');

    String? opcion = stdin.readLineSync()?.trim();

    switch (opcion) {
      case '1':
        agregarContacto(agenda);
        break;
      case '2':
        listarContactos(agenda);
        break;
      case '3':
        buscarContacto(agenda);
        break;
      case '4':
        eliminarContacto(agenda);
        break;
      case '5':
        print('Saliendo de la agenda...');
        ejecutando = false;
        break;
      default:
        print('Opción no válida. Intenta de nuevo.');
    }
  }
}
