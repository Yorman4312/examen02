// delete.dart
// Módulo encargado de eliminar una película de la lista.

import 'dart:io';
import 'data.dart';
import 'read.dart';

void eliminarPelicula() {
  print('\n========== ELIMINAR PELÍCULA ==========');

  if (peliculas.isEmpty) {
    print('⚠ No hay películas registradas para eliminar.');
    return;
  }

  // Mostrar la lista para que el usuario elija
  listarPeliculas();

  print('\nIngrese el número de la película que desea eliminar (0 para cancelar): ');
  final entrada = stdin.readLineSync();
  final numero = int.tryParse(entrada ?? '');

  if (numero == null) {
    print('✘ Entrada inválida. Operación cancelada.');
    return;
  }

  if (numero == 0) {
    print('ℹ Operación cancelada.');
    return;
  }

  if (numero < 1 || numero > peliculas.length) {
    print('✘ Número fuera de rango. Operación cancelada.');
    return;
  }

  final indice = numero - 1;
  final titulo = peliculas[indice]['titulo'];

  peliculas.removeAt(indice);

  print('\n✔ La película "$titulo" fue eliminada exitosamente.');
  print('========================================');
}