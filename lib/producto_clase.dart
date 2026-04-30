class Producto {
  String? id;
  String nombre;
  String categoria;
  String descripcion;
  double precio;
  String urlImagen; // <--- Nuevo campo para el link

  Producto({
    this.id, 
    required this.nombre, 
    required this.categoria, 
    required this.descripcion, 
    required this.precio,
    required this.urlImagen, // <--- Requerido
  });

  factory Producto.fromFirestore(String id, Map<String, dynamic> data) {
    return Producto(
      id: id,
      nombre: data['nombre'] ?? '',
      categoria: data['categoria'] ?? '',
      descripcion: data['descripcion'] ?? '',
      precio: (data['precio'] ?? 0.0).toDouble(),
      urlImagen: data['urlImagen'] ?? 'https://via.placeholder.com/150', // Imagen por defecto si no hay link
    );
  }
}