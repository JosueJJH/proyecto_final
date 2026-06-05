import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/user_model.dart';
import 'edit_profile_screen.dart';
import 'login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Future<void> _launchSocial(String handle, String platform) async {
    if (handle.isEmpty) return;
    
    Uri url;
    if (platform == 'Instagram') {
      final cleanHandle = handle.replaceAll('@', '').split('/').last;
      url = Uri.parse("https://www.instagram.com/$cleanHandle/");
    } else {
      // Para Facebook, si ya es un link lo usa, si no, lo construye
      if (handle.contains('facebook.com')) {
        url = Uri.parse(handle.startsWith('http') ? handle : "https://$handle");
      } else {
        url = Uri.parse("https://www.facebook.com/$handle");
      }
    }

    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('No se pudo abrir $platform')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi Perfil'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            // Foto de Perfil
            Center(
              child: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.blueAccent, width: 2),
                    ),
                    child: ClipOval(
                      child: currentUser.profileImageFile != null
                        ? Image.file(
                            currentUser.profileImageFile!,
                            width: 120,
                            height: 120,
                            fit: BoxFit.cover,
                          )
                        : Image.network(
                            currentUser.profileImageUrl,
                            width: 120,
                            height: 120,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) => Container(
                              width: 120,
                              height: 120,
                              color: Colors.grey[300],
                              child: const Icon(Icons.person, size: 60, color: Colors.grey),
                            ),
                          ),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: GestureDetector(
                      onTap: () async {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => EditProfileScreen()),
                        );
                        if (mounted) setState(() {});
                      },
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.blueAccent,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.edit, color: Colors.white, size: 20),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text(
              currentUser.name,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text(
              currentUser.email,
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 10),
            if (currentUser.phone.isNotEmpty)
              Text(
                '📞 ${currentUser.phone}',
                style: const TextStyle(color: Colors.blueAccent, fontWeight: FontWeight.bold),
              ),
            const SizedBox(height: 8),
            if (currentUser.instagram.isNotEmpty || currentUser.facebook.isNotEmpty)
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 16,
                runSpacing: 8,
                children: [
                  if (currentUser.instagram.isNotEmpty)
                    GestureDetector(
                      onTap: () => _launchSocial(currentUser.instagram, 'Instagram'),
                      child: const Text('📸 Instagram', style: TextStyle(color: Colors.purple, fontWeight: FontWeight.bold, decoration: TextDecoration.underline)),
                    ),
                  if (currentUser.facebook.isNotEmpty)
                    GestureDetector(
                      onTap: () => _launchSocial(currentUser.facebook, 'Facebook'),
                      child: const Text('🔵 Facebook', style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, decoration: TextDecoration.underline)),
                    ),
                ],
              ),
            const SizedBox(height: 20),
            // Descripción personalizada
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                currentUser.bio,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 14, fontStyle: FontStyle.italic),
              ),
            ),
            const SizedBox(height: 30),
            // Estadísticas
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildStatColumn('Categoría', currentUser.category),
                  _buildStatColumn('Precio base', '\$${currentUser.price.toStringAsFixed(0)}'),
                ],
              ),
            ),
            const SizedBox(height: 30),
            const Divider(),
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text('Vista previa de mi servicio', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: currentUser.serviceImageFile != null
                  ? Image.file(
                      currentUser.serviceImageFile!,
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    )
                  : Image.network(
                      currentUser.serviceImageUrl,
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        height: 200,
                        color: Colors.grey[200],
                        child: const Icon(Icons.image_not_supported, size: 50),
                      ),
                    ),
              ),
            ),
            const SizedBox(height: 20),
            const Divider(),
            // Opciones de cuenta
            _buildOptionItem(Icons.edit_note, 'Editar mi Servicio / Perfil', () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => EditProfileScreen()),
              );
              if (mounted) setState(() {});
            }),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => const LoginScreen()),
                      (route) => false,
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.red,
                    side: const BorderSide(color: Colors.red),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  child: const Text('Cerrar Sesión'),
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildStatColumn(String label, String value) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blueAccent),
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            label,
            style: const TextStyle(color: Colors.grey),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildOptionItem(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Colors.blueAccent),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
