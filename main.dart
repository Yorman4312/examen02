// main.dart
// Archivo principal. Muestra el menú y redirige a cada módulo del CRUD.

import 'dart:io';
import 'create.dart';
import 'read.dart';
import 'update.dart';
import 'delete.dart';

void main() {
  bool ejecutando = true;

  print('\n╔══════════════════════════════════════╗');
  print('║      SISTEMA DE REGISTRO DE          ║');
  print('║           PELÍCULAS 🎬               ║');
  print('╚══════════════════════════════════════╝');

  while (ejecutando) {
    print('\n----------- MENÚ PRINCIPAL -----------');
    print('  1. Registrar película');
    print('  2. Listar películas');
    print('  3. Modificar película');
    print('  4. Eliminar película');
    print('  5. Salir');
    print('--------------------------------------');
    stdout.write('Seleccione una opción: ');

    final entrada = stdin.readLineSync();
    final opcion = int.tryParse(entrada ?? '');

    switch (opcion) {
      case 1:
        registrarPelicula();
      case 2:
        listarPeliculas();
      case 3:
        modificarPelicula();
      case 4:
        eliminarPelicula();
      case 5:
        ejecutando = false;
        print('\n✔ ¡Hasta luego! Cerrando el programa...\n');
      default:
        print('✘ Opción inválida. Por favor ingrese un número del 1 al 5.');
    }
  }
}