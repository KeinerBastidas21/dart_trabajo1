import 'dart:io';

class Producto {
  String nombre;
  double precio;
  String categoria;
  bool disponible;

  Producto(this.nombre, this.precio, this.categoria, this.disponible);

  void mostrarInfo() {
    print("$nombre | 💲${precio.toStringAsFixed(2)} |  $categoria | ${disponible ? 'Disponible' : 'Agotado'}");
  }
}

class Carrito {
  List<Producto> productos = [];

  void agregarProducto(Producto producto) {
    if (producto.disponible) {
      productos.add(producto);
      print(" Producto '${producto.nombre}' agregado al carrito.");
    } else {
      print("⚠ El producto '${producto.nombre}' no está disponible.");
    }
  }

  double calcularSubtotal() {
    return productos.fold(0, (suma, prod) => suma + prod.precio);
  }

  double aplicarDescuento(double porcentaje) {
    return calcularSubtotal() * (porcentaje / 100);
  }

  double calcularImpuestos(double porcentaje) {
    return calcularSubtotal() * (porcentaje / 100);
  }

  double calcularTotal(double descuentoPorcentaje, double impuestoPorcentaje) {
    double subtotal = calcularSubtotal();
    double descuento = aplicarDescuento(descuentoPorcentaje);
    double impuestos = calcularImpuestos(impuestoPorcentaje);
    return subtotal - descuento + impuestos;
  }

  void mostrarResumen(double descuento, double impuestos) {
    print("\n RESUMEN DE COMPRA");
    productos.forEach((p) => p.mostrarInfo());
    print("\nSubtotal: 💲${calcularSubtotal().toStringAsFixed(2)}");
    print("Descuento: -💲${aplicarDescuento(descuento).toStringAsFixed(2)}");
    print("Impuestos: +💲${calcularImpuestos(impuestos).toStringAsFixed(2)}");
    print("TOTAL: ${calcularTotal(descuento, impuestos).toStringAsFixed(2)}");
  }
}

void main() {
  // Lista de productos
  List<Producto> catalogo = [
    Producto("Camiseta", 20.0, "Ropa", true),
    Producto("Pantalón", 35.0, "Ropa", true),
    Producto("Zapatos", 50.0, "Calzado", false),
    Producto("Mochila", 25.0, "Accesorios", true),
    Producto("Audífonos", 15.0, "Electrónica", true),
  ];

  Carrito carrito = Carrito();

  print(" SISTEMA DE CARRITO DE COMPRAS");

  while (true) {
    print("1. Ver productos");
    print("2. Agregar producto al carrito");
    print("3. Ver resumen de compra");
    print("4. Salir");

    stdout.write("Seleccione una opción: ");
    int opcion = int.tryParse(stdin.readLineSync()!) ?? 0;

    if (opcion == 1) {
      print("\n CATÁLOGO DE PRODUCTOS:");
      for (int i = 0; i < catalogo.length; i++) {
        print("${i + 1}. ");
        catalogo[i].mostrarInfo();
      }

    } else if (opcion == 2) {
      stdout.write("Ingrese el número del producto: ");
      int index = int.tryParse(stdin.readLineSync()!) ?? 0;

      if (index > 0 && index <= catalogo.length) {
        carrito.agregarProducto(catalogo[index - 1]);
      } else {
        print("⚠ Producto inválido.");
      }

    } else if (opcion == 3) {
      stdout.write("Ingrese el porcentaje de descuento (%): ");
      double descuento = double.tryParse(stdin.readLineSync()!) ?? 0;
      stdout.write("Ingrese el porcentaje de impuestos (%): ");
      double impuestos = double.tryParse(stdin.readLineSync()!) ?? 0;

      carrito.mostrarResumen(descuento, impuestos);

    } else if (opcion == 4) {
      print(" Gracias por su compra. Saliendo...");
      break;

    } else {
      print("⚠ Opción inválida, intente nuevamente.");
    }
  }
}