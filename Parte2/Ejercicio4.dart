
import 'dart:io';

class Cuenta {
	String titular;
	double _saldo = 0.0; 

	Cuenta(this.titular, [double saldoInicial = 0.0]) {
		if (saldoInicial > 0) _saldo = saldoInicial;
	}

	double get saldo => _saldo; 

	bool depositar(double cantidad) {
		if (cantidad <= 0) return false;
		_saldo += cantidad;
		return true;
	}

	bool retirar(double cantidad) {
		if (cantidad <= 0) return false;
		if (cantidad > _saldo) return false;
		_saldo -= cantidad;
		return true;
	}
}

void main() {
	stdout.writeln('Ingrese el nombre del titular:');
	String? nombre = stdin.readLineSync();
	if (nombre == null || nombre.trim().isEmpty) {
		stdout.writeln('Nombre inválido. Saliendo.');
		return;
	}

	var cuenta = Cuenta(nombre.trim());

	while (true) {
		stdout.writeln('\nSaldo actual: \$${cuenta.saldo}');
		stdout.writeln('Elija opción: 1) Depositar 2) Retirar 3) Salir');
		String? opcion = stdin.readLineSync();
		if (opcion == '1') {
			stdout.writeln('Ingrese monto a depositar:');
			String? monto = stdin.readLineSync();
			double? m = double.tryParse(monto ?? '');
			if (m == null || !cuenta.depositar(m)) {
				stdout.writeln('Cantidad inválida.');
			} else {
				stdout.writeln('Depositado.');
			}
		} else if (opcion == '2') {
			stdout.writeln('Ingrese monto a retirar:');
			String? monto = stdin.readLineSync();
			double? m = double.tryParse(monto ?? '');
			if (m == null || !cuenta.retirar(m)) {
				stdout.writeln('No se pudo retirar (cantidad inválida o fondos insuficientes).');
			} else {
				stdout.writeln('Retirado.');
			}
		} else if (opcion == '3') {
			stdout.writeln('Saliendo.');
			break;
		} else {
			stdout.writeln('Opción no válida.');
		}
	}
}

