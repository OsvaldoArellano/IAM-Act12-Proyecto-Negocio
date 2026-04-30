import 'package:cloud_firestore/cloud_firestore.dart';
import 'producto_clase.dart';

class GestionInventario {
  // Referencia a la colección en Firebase Console
  static final CollectionReference _db = 
      FirebaseFirestore.instance.collection('productos');

  // CREAR
  static Future<void> agregar(Producto p) {
    return _db.add({
      'nombre': p.nombre,
      'categoria': p.categoria,
      'descripcion': p.descripcion,
      'precio': p.precio,
      'urlImagen': p.urlImagen,
      'fecha_creacion': FieldValue.serverTimestamp(),
    });
  }

  // ACTUALIZAR
  static Future<void> actualizar(Producto p) {
    return _db.doc(p.id).update({
      'nombre': p.nombre,
      'categoria': p.categoria,
      'descripcion': p.descripcion,
      'precio': p.precio,
      'urlImagen': p.urlImagen,
    });
  }

  // ELIMINAR
  static Future<void> eliminar(String id) {
    return _db.doc(id).delete();
  }

  // LEER EN TIEMPO REAL (Stream)
  static Stream<List<Producto>> obtenerStream() {
    return _db.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return Producto.fromFirestore(doc.id, doc.data() as Map<String, dynamic>);
      }).toList();
    });
  }
}