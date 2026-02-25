// create.dart
// Módulo encargado de registrar una nueva película en la lista.

import 'dart:io';
import 'data.dart';

void registrarPelicula() {
  print('\n========== REGISTRAR PELÍCULA ==========');

  // Título
  String titulo = '';
  while (titulo.isEmpty) {
    stdout.write('Título de la película: ');
    titulo = stdin.readLineSync()?.trim() ?? '';
    if (titulo.isEmpty) {
      print('⚠ El título no puede estar vacío.');
    }
  }

  // Director
  String director = '';
  while (director.isEmpty) {
    stdout.write('Director: ');
    director = stdin.readLineSync()?.trim() ?? '';
    if (director.isEmpty) {
      print('⚠ El director no puede estar vacío.');
    }
  }

  // Año
  int? anio;
  final int anioActual = DateTime.now().year;
  while (anio == null || anio < 1888 || anio > anioActual) {
    stdout.write('Año de estreno (1888 - $anioActual): ');
    anio = int.tryParse(stdin.readLineSync()?.trim() ?? '');
    if (anio == null || anio < 1888 || anio > anioActual) {
      print('⚠ Ingrese un año válido entre 1888 y $anioActual.');
    }
  }

  // Género
  String genero = '';
  while (genero.isEmpty) {
    stdout.write('Género (ej. Acción, Drama, Comedia): ');
    genero = stdin.readLineSync()?.trim() ?? '';
    if (genero.isEmpty) {
      print('⚠ El género no puede estar vacío.');
    }
  }

  // Guardar película
  peliculas.add({
    'titulo': titulo,
    'director': director,
    'anio': anio,
    'genero': genero,
  });

  print('\n✔ La película "$titulo" fue registrada exitosamente.');
  print('Número asignado: ${peliculas.length}');
  print('========================================');
}