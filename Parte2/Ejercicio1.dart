import 'dart:io';


void main() {
  List<double> ventas = [];
  const int cantidadVentas = 5;

  print('Ingrese $cantidadVentas montos de ventas:');
  for (var i = 1; i <= cantidadVentas; i++) {
    stdout.write('Venta $i: ');
    String? entrada = stdin.readLineSync();
    double? monto = double.tryParse(entrada?.replaceAll(',', '.') ?? '');

    if (monto == null) {
      print('Entrada inválida. Intente nuevamente.');
      i--;
      continue;
    }

    ventas.add(monto);
  }

  double total = ventas.reduce((a, b) => a + b);
  double promedio = total / ventas.length;
  double ventaMayor = ventas.reduce((a, b) => a > b ? a : b);
  List<double> ventasMayores50 = ventas.where((venta) => venta > 50).toList();

  print('Total de ventas: \$${total.toStringAsFixed(2)}');
  print('Promedio de ventas: \$${promedio.toStringAsFixed(2)}');
  print('Venta mayor: \$${ventaMayor.toStringAsFixed(2)}');
  print('Ventas mayores a 50: $ventasMayores50');
}