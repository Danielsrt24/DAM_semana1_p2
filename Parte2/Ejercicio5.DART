import 'dart:io';
const double pi = 3.141592653589793;


abstract class Figura {
  double calcularArea();
}

class Rectangulo implements Figura {
	final double anchoRectangulo;
	final double altoRectangulo;
	Rectangulo(this.anchoRectangulo, this.altoRectangulo);
	double calcularArea() => anchoRectangulo * altoRectangulo;
}


class Circulo implements Figura {
	final double radioCirculo;
	Circulo(this.radioCirculo);
	double calcularArea() => pi * radioCirculo * radioCirculo;
}

void main() {
	final listaFiguras = <Figura>[];
	listaFiguras.add(Rectangulo(3, 4));
	listaFiguras.add(Circulo(2.5));
	listaFiguras.add(Rectangulo(5, 2));
	stdout.writeln('Desea agregar una figura? (s/n)');
	String? respuesta = stdin.readLineSync();
	while (respuesta != null && respuesta.toLowerCase() == 's') {
		stdout.writeln('Tipo (r=rectangulo, c=circulo):');
		String? tipoFigura = stdin.readLineSync();
		if (tipoFigura == null) break;
		if (tipoFigura.toLowerCase() == 'r') {
			stdout.writeln('Ancho:');
			double anchoRect = double.parse(stdin.readLineSync() ?? '0');
			stdout.writeln('Alto:');
			double altoRect = double.parse(stdin.readLineSync() ?? '0');
			listaFiguras.add(Rectangulo(anchoRect, altoRect));
		} else if (tipoFigura.toLowerCase() == 'c') {
			stdout.writeln('Radio:');
			double radioCirc = double.parse(stdin.readLineSync() ?? '0');
			listaFiguras.add(Circulo(radioCirc));
		}
		stdout.writeln('Desea agregar otra figura? (s/n)');
		respuesta = stdin.readLineSync();
	}
	for (var indice = 0; indice < listaFiguras.length; indice++) {
		final figura = listaFiguras[indice];
		stdout.writeln('Figura ${indice + 1}: ${figura.runtimeType} - Área: ${figura.calcularArea().toStringAsFixed(2)}');
	}
}