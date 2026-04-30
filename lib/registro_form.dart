import 'package:flutter/material.dart';
import 'producto_clase.dart';
import 'gestion_inventario.dart';

class RegistroForm extends StatefulWidget {
  const RegistroForm({super.key});

  @override
  State<RegistroForm> createState() => _RegistroFormState();
}

class _RegistroFormState extends State<RegistroForm> {
  final _formKey = GlobalKey<FormState>();
  
  // Controladores
  final _nombreCtrl = TextEditingController();
  final _catCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _precioCtrl = TextEditingController();
  final _urlCtrl = TextEditingController(); // <--- NUEVO CONTROLADOR PARA LA IMAGEN

  String? _editId;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final Producto? p = ModalRoute.of(context)!.settings.arguments as Producto?;
    if (p != null) {
      _editId = p.id;
      _nombreCtrl.text = p.nombre;
      _catCtrl.text = p.categoria;
      _descCtrl.text = p.descripcion;
      _precioCtrl.text = p.precio.toString();
      _urlCtrl.text = p.urlImagen; // <--- CARGA EL LINK SI ESTAMOS EDITANDO
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow[50],
      appBar: AppBar(
        title: Text(_editId == null ? "Nuevo Producto" : "Editar Producto", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: Colors.red[900],
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Card(
              elevation: 10,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(30),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _editId == null ? "Agregar Producto" : "Actualizar Producto",
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.red[900]),
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        controller: _nombreCtrl, 
                        decoration: InputDecoration(
                          labelText: "Nombre del Artículo", 
                          prefixIcon: const Icon(Icons.edit, color: Colors.blue),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        validator: (v) => v!.isEmpty ? "Campo obligatorio" : null,
                      ),
                      const SizedBox(height: 15),
                      TextFormField(
                        controller: _catCtrl, 
                        decoration: InputDecoration(
                          labelText: "Categoría", 
                          prefixIcon: const Icon(Icons.category, color: Colors.pink),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                      const SizedBox(height: 15),
                      TextFormField(
                        controller: _descCtrl, 
                        decoration: InputDecoration(
                          labelText: "Descripción", 
                          prefixIcon: const Icon(Icons.description, color: Colors.orange),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                      const SizedBox(height: 15),
                      TextFormField(
                        controller: _precioCtrl, 
                        decoration: InputDecoration(
                          labelText: "Precio", 
                          prefixIcon: const Icon(Icons.attach_money, color: Colors.green),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        keyboardType: TextInputType.number,
                      ),
                      const SizedBox(height: 15),
                      TextFormField(
                        controller: _urlCtrl, 
                        decoration: InputDecoration(
                          labelText: "URL de la Imagen (Link)", 
                          prefixIcon: const Icon(Icons.link, color: Colors.purple),
                          hintText: "https://ejemplo.com/foto.jpg",
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                      const SizedBox(height: 30),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red[900], 
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          minimumSize: const Size(double.infinity, 60),
                          elevation: 5,
                        ),
                        onPressed: () async {
                          if (_formKey.currentState!.validate()) {
                            final p = Producto(
                              id: _editId,
                              nombre: _nombreCtrl.text,
                              categoria: _catCtrl.text,
                              descripcion: _descCtrl.text,
                              precio: double.tryParse(_precioCtrl.text) ?? 0.0,
                              urlImagen: _urlCtrl.text.isEmpty 
                                  ? 'https://via.placeholder.com/150'
                                  : _urlCtrl.text,
                            );

                            if (_editId == null) {
                              await GestionInventario.agregar(p);
                            } else {
                              await GestionInventario.actualizar(p);
                            }
                            
                            if (mounted) Navigator.pop(context);
                          }
                        },
                        child: Text(
                          _editId == null ? "GUARDAR EN PRODUCTOS" : "ACTUALIZAR PRODUCTO", 
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}