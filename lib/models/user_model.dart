import 'package:flutter/material.dart';
import 'dart:io';
import 'package:shared_preferences/shared_preferences.dart';

class UserProfile extends ChangeNotifier {
  String name;
  String email;
  String password; // Añadido para el login real
  String phone;
  String instagram;
  String facebook;
  String bio;
  String category;
  double price;
  String profileImageUrl;
  String serviceImageUrl;
  File? profileImageFile;
  File? serviceImageFile;
  String location;
  bool isProvider;

  UserProfile({
    this.name = 'Nuevo Usuario',
    this.email = '',
    this.password = '',
    this.phone = '',
    this.instagram = '',
    this.facebook = '',
    this.bio = '',
    this.category = 'Otros',
    this.price = 0.0,
    this.profileImageUrl = 'https://cdn-icons-png.flaticon.com/512/3135/3135715.png',
    this.serviceImageUrl = 'https://img.freepik.com/foto-gratis/herramientas-construccion-sobre-fondo-azul_23-2148813214.jpg',
    this.location = 'Monterrey, México',
    this.isProvider = false,
  });

  Future<void> saveToLocal() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('name', name);
    await prefs.setString('email', email);
    await prefs.setString('password', password);
    await prefs.setString('phone', phone);
    await prefs.setString('instagram', instagram);
    await prefs.setString('facebook', facebook);
    await prefs.setString('bio', bio);
    await prefs.setString('category', category);
    await prefs.setDouble('price', price);
    await prefs.setString('profileImageUrl', profileImageUrl);
    await prefs.setString('serviceImageUrl', serviceImageUrl);
    await prefs.setBool('isProvider', isProvider);
    // Nota: Las imágenes de galería (File) no se guardan fácilmente en prefs
    // Se recomienda usar el path si es persistente, pero para este proyecto las URL bastarán.
  }

  Future<void> loadFromLocal() async {
    final prefs = await SharedPreferences.getInstance();
    name = prefs.getString('name') ?? 'Nuevo Usuario';
    email = prefs.getString('email') ?? '';
    password = prefs.getString('password') ?? '';
    phone = prefs.getString('phone') ?? '';
    instagram = prefs.getString('instagram') ?? '';
    facebook = prefs.getString('facebook') ?? '';
    bio = prefs.getString('bio') ?? '';
    category = prefs.getString('category') ?? 'Otros';
    price = prefs.getDouble('price') ?? 0.0;
    profileImageUrl = prefs.getString('profileImageUrl') ?? 'https://cdn-icons-png.flaticon.com/512/3135/3135715.png';
    serviceImageUrl = prefs.getString('serviceImageUrl') ?? 'https://img.freepik.com/foto-gratis/herramientas-construccion-sobre-fondo-azul_23-2148813214.jpg';
    isProvider = prefs.getBool('isProvider') ?? false;
    notifyListeners();
  }

  void updateProfile({
    String? name,
    String? email,
    String? password,
    String? phone,
    String? instagram,
    String? facebook,
    String? bio,
    String? category,
    double? price,
    String? profileImageUrl,
    String? serviceImageUrl,
    File? profileImageFile,
    File? serviceImageFile,
    bool? isProvider,
  }) {
    if (name != null) this.name = name;
    if (email != null) this.email = email;
    if (password != null) this.password = password;
    if (phone != null) this.phone = phone;
    if (instagram != null) this.instagram = instagram;
    if (facebook != null) this.facebook = facebook;
    if (bio != null) this.bio = bio;
    if (category != null) this.category = category;
    if (price != null) this.price = price;
    if (profileImageUrl != null) this.profileImageUrl = profileImageUrl;
    if (serviceImageUrl != null) this.serviceImageUrl = serviceImageUrl;
    if (profileImageFile != null) this.profileImageFile = profileImageFile;
    if (serviceImageFile != null) this.serviceImageFile = serviceImageFile;
    if (isProvider != null) this.isProvider = isProvider;
    
    saveToLocal(); // Guardar cada vez que se actualiza
    notifyListeners();
  }
}

// Singleton para simular persistencia en la sesión actual
final currentUser = UserProfile();
