import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../models/user_model.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late TextEditingController _nameController;
  late TextEditingController _phoneController;
  late TextEditingController _instagramController;
  late TextEditingController _facebookController;
  late TextEditingController _bioController;
  late TextEditingController _priceController;
  
  File? _profileImageFile;
  File? _serviceImageFile;
  final ImagePicker _picker = ImagePicker();

  String _selectedCategory = currentUser.category;
  final List<String> _categories = ['Plomería', 'Limpieza', 'Electricidad', 'Hogar', 'Otros'];

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: currentUser.name);
    _phoneController = TextEditingController(text: currentUser.phone);
    _instagramController = TextEditingController(text: currentUser.instagram);
    _facebookController = TextEditingController(text: currentUser.facebook);
    _bioController = TextEditingController(text: currentUser.bio);
    _priceController = TextEditingController(text: currentUser.price.toString());
    _profileImageFile = currentUser.profileImageFile;
    _serviceImageFile = currentUser.serviceImageFile;
  }

  Future<void> _pickImage(bool isProfile) async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        if (isProfile) {
          _profileImageFile = File(image.path);
        } else {
          _serviceImageFile = File(image.path);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Editar Perfil / Servicio'),
        actions: [
            IconButton(
              icon: const Icon(Icons.check),
              onPressed: () {
                currentUser.updateProfile(
                  name: _nameController.text,
                  phone: _phoneController.text,
                  instagram: _instagramController.text,
                  facebook: _facebookController.text,
                  bio: _bioController.text,
                  category: _selectedCategory,
                  price: double.tryParse(_priceController.text) ?? 0.0,
                  profileImageFile: _profileImageFile,
                  serviceImageFile: _serviceImageFile,
                  isProvider: true, // Ahora ya es un prestador
                );
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Perfil y servicio actualizados')),
                );
              },
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Fotos de Galería', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      const Text('Perfil'),
                      const SizedBox(height: 8),
                      GestureDetector(
                        onTap: () => _pickImage(true),
                        child: Container(
                          height: 100,
                          width: 100,
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.blueAccent),
                          ),
                          child: _profileImageFile != null 
                            ? ClipRRect(borderRadius: BorderRadius.circular(9), child: Image.file(_profileImageFile!, fit: BoxFit.cover))
                            : const Icon(Icons.add_a_photo, color: Colors.blueAccent),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    children: [
                      const Text('Servicio'),
                      const SizedBox(height: 8),
                      GestureDetector(
                        onTap: () => _pickImage(false),
                        child: Container(
                          height: 100,
                          width: 150,
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.blueAccent),
                          ),
                          child: _serviceImageFile != null 
                            ? ClipRRect(borderRadius: BorderRadius.circular(9), child: Image.file(_serviceImageFile!, fit: BoxFit.cover))
                            : const Icon(Icons.add_a_photo, color: Colors.blueAccent),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),
            const Text('Redes Sociales', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            TextField(
              controller: _instagramController,
              decoration: const InputDecoration(
                labelText: 'Enlace de Instagram', 
                border: OutlineInputBorder(),
                hintText: 'ej: instagram.com/tu_usuario'
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: _facebookController,
              decoration: const InputDecoration(
                labelText: 'Enlace de Facebook', 
                border: OutlineInputBorder(),
                hintText: 'ej: facebook.com/tu_perfil'
              ),
            ),
            const SizedBox(height: 30),
            const Text('Información Pública', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Nombre o Negocio', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _phoneController,
              decoration: const InputDecoration(labelText: 'WhatsApp (Solo números)', border: OutlineInputBorder()),
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 20),
            DropdownButtonFormField<String>(
              initialValue: _selectedCategory,
              decoration: const InputDecoration(labelText: 'Categoría', border: OutlineInputBorder()),
              items: _categories.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
              onChanged: (value) => setState(() => _selectedCategory = value!),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _priceController,
              decoration: const InputDecoration(labelText: 'Precio base', border: OutlineInputBorder(), prefixText: r'$'),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _bioController,
              decoration: const InputDecoration(labelText: 'Descripción', border: OutlineInputBorder()),
              maxLines: 4,
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
