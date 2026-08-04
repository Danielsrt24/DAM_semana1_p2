import 'dart:io';

class Estudiante {
  String nombreEstudiante;
  String nombreCarrera;
  List<double> listaNotas = [];

  Estudiante(this.nombreEstudiante, this.nombreCarrera, [List<double>? notasIniciales]) {
    if (notasIniciales != null) {
      for (var nota in notasIniciales) {
        agregarNota(nota);
      }
    }
  }

  double get promedio {
    if (listaNotas.isEmpty) return 0.0;
    double suma = 0.0;
    for (var nota in listaNotas) {
      suma += nota;
    }
    return suma / listaNotas.length;
  }

  bool get aprobado => promedio >= 6;

  void agregarNota(double nota) {
    if (nota < 0 || nota > 10) {
      stdout.writeln('Nota inválida: $nota. Debe estar entre 0 y 10.');
      return;
    }
    listaNotas.add(nota);
  }

  String obtenerDescripcion() {
    return 'Estudiante: $nombreEstudiante\nCarrera: $nombreCarrera\nNotas: ${listaNotas.join(', ')}\nPromedio: ${promedio.toStringAsFixed(2)}\nAprobado: ${aprobado ? 'Sí' : 'No'}';
  }
}

void main() {
  stdout.write('Nombre del estudiante: ');
  final nombre = stdin.readLineSync() ?? '';
  stdout.write('Carrera: ');
  final carrera = stdin.readLineSync() ?? '';

  final estudiante = Estudiante(nombre, carrera);

  while (true) {
    stdout.write('Ingrese una nota (o "fin" para terminar): ');
    final entrada = stdin.readLineSync();
    if (entrada == null || entrada.toLowerCase() == 'fin') {
      break;
    }
    final nota = double.tryParse(entrada);
    if (nota == null) {
      stdout.writeln('Entrada no válida. Intente de nuevo.');
      continue;
    }
    estudiante.agregarNota(nota);
  }

  stdout.writeln('\nResultado:');
  stdout.writeln(estudiante.obtenerDescripcion());
}
