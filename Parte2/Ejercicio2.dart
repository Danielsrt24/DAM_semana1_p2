import 'dart:io';

void main() {
  List<Map<String, dynamic>> inventario = [];

  for (int i = 1; i <= 3; i++) {
    print("\nIngrese los datos del producto $i");

    stdout.write("Nombre: ");
    String nombre = stdin.readLineSync()!;

    stdout.write("Precio: ");
    double precio = double.parse(stdin.readLineSync()!);

    stdout.write("Cantidad: ");
    int cantidad = int.parse(stdin.readLineSync()!);

    stdout.write("¿Está disponible? (si/no): ");
    String respuesta = stdin.readLineSync()!.toLowerCase();

    bool disponible = respuesta == "si";

    inventario.add({
      "nombre": nombre,
      "precio": precio,
      "cantidad": cantidad,
      "disponible": disponible,
    });
  }

  double valorTotal = 0;

  print("\n=== Productos disponibles ===");

  for (var producto in inventario) {
    if (producto["disponible"]) {
      print(
          "${producto["nombre"]} - Precio: \$${producto["precio"]} - Cantidad: ${producto["cantidad"]}");

      valorTotal += producto["precio"] * producto["cantidad"];
    }
  }

  print("\nValor total del inventario disponible: \$${valorTotal.toStringAsFixed(2)}");
}