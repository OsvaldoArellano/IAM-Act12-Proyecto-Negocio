import 'package:flutter/material.dart';
import 'gestion_inventario.dart';
import 'producto_clase.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ListaProductos extends StatefulWidget {
  const ListaProductos({super.key});

  @override
  State<ListaProductos> createState() => _ListaProductosState();
}

class _ListaProductosState extends State<ListaProductos> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Inventario La Casita",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.red[900],
        iconTheme: const IconThemeData(color: Colors.white),

        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await FirebaseAuth.instance.signOut();

              if (context.mounted) {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/',
                  (route) => false,
                );
              }
            },
          )
        ],
      ),
      body: Container(
        color: Colors.yellow[50],
        child: StreamBuilder<List<Producto>>(
          stream: GestionInventario.obtenerStream(),
          builder: (context, snapshot) {
            if (snapshot.hasError) return Center(child: Text("Error: ${snapshot.error}"));
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator(color: Colors.red[900]));
            }

            final productos = snapshot.data ?? [];

            if (productos.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.inventory_2_outlined, size: 80, color: Colors.red[200]),
                    const SizedBox(height: 16),
                    Text("No hay productos. ¡Agrega el primero!", style: TextStyle(fontSize: 18, color: Colors.red[900], fontWeight: FontWeight.w500)),
                  ],
                )
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.only(left: 12, right: 12, top: 12, bottom: 80),
              itemCount: productos.length,
              itemBuilder: (context, index) {
                final p = productos[index];
                return Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    // --- AQUÍ SE MUESTRA LA IMAGEN DE LA BASE DE DATOS ---
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        p.urlImagen,
                        width: 55,
                        height: 55,
                        fit: BoxFit.cover,
                        // Si el link está roto o no hay internet, muestra un icono de error
                        errorBuilder: (context, error, stackTrace) => 
                            const Icon(Icons.image_not_supported, size: 40, color: Colors.grey),
                        // Mientras descarga la imagen muestra un circulito de carga
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return const SizedBox(
                            width: 55, 
                            child: Center(child: CircularProgressIndicator(strokeWidth: 2))
                          );
                        },
                      ),
                    ),
                    title: Text(p.nombre, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Text("${p.categoria}  •  \$${p.precio}", style: TextStyle(color: Colors.grey[700], fontWeight: FontWeight.w500)),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.blue[50],
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            icon: const Icon(Icons.edit, color: Colors.blue),
                            onPressed: () => Navigator.pushNamed(context, '/registro', arguments: p),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.red[50],
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => _confirmarEliminacion(p),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.red[900],
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_shopping_cart),
        label: const Text("Nuevo", style: TextStyle(fontWeight: FontWeight.bold)),
        elevation: 6,
        onPressed: () => Navigator.pushNamed(context, '/registro'),
      ),
    );
  }

  void _confirmarEliminacion(Producto p) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("¿Eliminar producto?"),
        content: Text("Se borrará '${p.nombre}' permanentemente."),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("CANCELAR")),
          TextButton(
            onPressed: () {
              GestionInventario.eliminar(p.id!);
              Navigator.pop(context);
            }, 
            child: const Text("ELIMINAR", style: TextStyle(color: Colors.red))
          ),
        ],
      ),
    );
  }
}