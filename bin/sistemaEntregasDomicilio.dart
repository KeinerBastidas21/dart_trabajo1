import 'dart:io';

// Clase Cliente
class Cliente {
  String nombre;
  String direccion;
  String telefono;

  Cliente(this.nombre, this.direccion, this.telefono);

  void mostrarInfo() {
    print(" Cliente: $nombre |  Dirección: $direccion |  Tel: $telefono");
  }
}

// Clase Producto
class Producto {
  String nombre;
  double precio;

  Producto(this.nombre, this.precio);

  void mostrarInfo() {
    print(" $nombre - ${precio.toStringAsFixed(2)}");
  }
}

// Clase Pedido
class Pedido {
  Cliente cliente;
  List<Producto> productos;
  double costoDomicilio;
  int tiempoEstimado; // en minutos

  Pedido(this.cliente, this.productos, this.costoDomicilio, this.tiempoEstimado);

  double calcularTotal() {
    double subtotal = productos.fold(0, (sum, prod) => sum + prod.precio);
    return subtotal + costoDomicilio;
  }

  void mostrarResumen() {
    print("\n RESUMEN DEL PEDIDO");
    cliente.mostrarInfo();
    print("\n Productos solicitados:");
    productos.forEach((p) => p.mostrarInfo());
    print("\n Costo de domicilio: ${costoDomicilio.toStringAsFixed(2)}");
    print(" Tiempo estimado de entrega: $tiempoEstimado minutos");
    print(" TOTAL: ${calcularTotal().toStringAsFixed(2)}");
  }
}

void main() {
  // Catálogo de productos
  List<Producto> catalogo = [
    Producto("Pizza", 25.0),
    Producto("Hamburguesa", 15.0),
    Producto("Ensalada", 12.0),
    Producto("Refresco", 5.0),
    Producto("Postre", 8.0),
  ];

  print(" SISTEMA DE PEDIDOS A DOMICILIO");

  // Registro de cliente
  stdout.write("Ingrese nombre del cliente: ");
  String nombre = stdin.readLineSync()!;
  stdout.write("Ingrese dirección: ");
  String direccion = stdin.readLineSync()!;
  stdout.write("Ingrese teléfono: ");
  String telefono = stdin.readLineSync()!;

  Cliente cliente = Cliente(nombre, direccion, telefono);

  // Selección de productos
  List<Producto> carrito = [];
  while (true) {
    print("\n MENÚ DISPONIBLE:");
    for (int i = 0; i < catalogo.length; i++) {
      print("${i + 1}. ${catalogo[i].nombre} - ${catalogo[i].precio.toStringAsFixed(2)}");
    }
    print("0. Finalizar selección");

    stdout.write("Seleccione el producto: ");
    int opcion = int.tryParse(stdin.readLineSync()!) ?? -1;

    if (opcion == 0) break;
    if (opcion > 0 && opcion <= catalogo.length) {
      carrito.add(catalogo[opcion - 1]);
      print(" Producto agregado.");
    } else {
      print(" Opción inválida.");
    }
  }

  // Datos del pedido
  stdout.write("Ingrese el costo de domicilio: ");
  double costoDomicilio = double.tryParse(stdin.readLineSync()!) ?? 0;
  stdout.write("Ingrese el tiempo estimado de entrega (min): ");
  int tiempoEstimado = int.tryParse(stdin.readLineSync()!) ?? 0;

  Pedido pedido = Pedido(cliente, carrito, costoDomicilio, tiempoEstimado);

  // Mostrar resumen
  pedido.mostrarResumen();
}