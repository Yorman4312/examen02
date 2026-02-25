// update.dart
// Módulo encargado de modificar los datos de una película registrada.

import 'dart:io';
import 'data.dart';
import 'read.dart';

void modificarPelicula() {
  print('\n========== MODIFICAR PELÍCULA ==========');

  if (peliculas.isEmpty) {
    print('⚠ No hay películas registradas para modificar.');
    return;
  }

  // Mostrar la lista para que el usuario elija
  listarPeliculas();

  int? numero;
  while (numero == null || numero < 1 || numero > peliculas.length) {
    stdout.write('\nIngrese el número de la película a modificar (0 para cancelar): ');
    numero = int.tryParse(stdin.readLineSync()?.trim() ?? '');

    if (numero == null) {
      print('✘ Entrada inválida.');
      continue;
    }
    if (numero == 0) {
      print('ℹ Operación cancelada.');
      return;
    }
    if (numero < 1 || numero > peliculas.length) {
      print('⚠ Número fuera de rango. Intente nuevamente.');
      numero = null;
    }
  }

  final indice = numero - 1;
  final pelicula = peliculas[indice];

  print('\nPelícula seleccionada:');
  print('  Título   : ${pelicula['titulo']}');
  print('  Director : ${pelicula['director']}');
  print('  Año      : ${pelicula['anio']}');
  print('  Género   : ${pelicula['genero']}');
  print('\nPresione ENTER para mantener el valor actual.');

  // Modificar título
  stdout.write('\nNuevo título [${pelicula['titulo']}]: ');
  final nuevoTitulo = stdin.readLineSync()?.trim() ?? '';
  if (nuevoTitulo.isNotEmpty) {
    pelicula['titulo'] = nuevoTitulo;
  }

  // Modificar director
  stdout.write('Nuevo director [${pelicula['director']}]: ');
  final nuevoDirector = stdin.readLineSync()?.trim() ?? '';
  if (nuevoDirector.isNotEmpty) {
    pelicula['director'] = nuevoDirector;
  }

  // Modificar año
  final int anioActual = DateTime.now().year;
  while (true) {
    stdout.write('Nuevo año [${pelicula['anio']}]: ');
    final inputAnio = stdin.readLineSync()?.trim() ?? '';

    // El usuario presionó Enter: mantener valor actual
    if (inputAnio.isEmpty) break;

    final nuevoAnio = int.tryParse(inputAnio);
    if (nuevoAnio != null && nuevoAnio >= 1888 && nuevoAnio <= anioActual) {
      pelicula['anio'] = nuevoAnio;
      break;
    } else {
      print('⚠ Año inválido. Ingrese un año entre 1888 y $anioActual, o presione Enter para mantener el valor actual.');
    }
  }

  // Modificar género
  stdout.write('Nuevo género [${pelicula['genero']}]: ');
  final nuevoGenero = stdin.readLineSync()?.trim() ?? '';
  if (nuevoGenero.isNotEmpty) {
    pelicula['genero'] = nuevoGenero;
  }

  print('\n✔ La película "${pelicula['titulo']}" fue modificada exitosamente.');
  print('========================================');
}