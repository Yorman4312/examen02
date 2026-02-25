// read.dart
// Módulo encargado de listar todas las películas registradas.

import 'data.dart';

void listarPeliculas() {
  print('\n========== LISTA DE PELÍCULAS ==========');

  if (peliculas.isEmpty) {
    print('⚠ No hay películas registradas aún.');
    return;
  }

  for (int i = 0; i < peliculas.length; i++) {
    final p = peliculas[i];
    print('\n[${i + 1}]');
    print('  Título   : ${p['titulo']}');
    print('  Director : ${p['director']}');
    print('  Año      : ${p['anio']}');
    print('  Género   : ${p['genero']}');
  }

  print('\n========================================');
  print('✔ Total de películas registradas: ${peliculas.length}');
}