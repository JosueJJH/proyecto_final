import 'package:flutter/material.dart';
import 'dart:async';
import '../models/service_model.dart';
import '../models/user_model.dart';
import '../widgets/service_card.dart';
import '../theme_manager.dart';
import 'profile_screen.dart';
import 'edit_profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Service> displayedServices = List.from(dummyServices);
  String selectedCategory = 'Todos';
  final TextEditingController _searchController = TextEditingController();
  int _tapCount = 0;
  Timer? _tapTimer;

  final List<String> categories = [
    'Todos',
    'Plomería',
    'Limpieza',
    'Electricidad',
    'Hogar',
    'Otros',
  ];

  @override
  void initState() {
    super.initState();
    _filterServices();
  }

  @override
  void dispose() {
    _tapTimer?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _filterServices() {
    setState(() {
      // Combinamos servicios base con el perfil del usuario actual (si ya es proveedor)
      final allServices = List<Service>.from(dummyServices);
      
      if (currentUser.isProvider) {
        allServices.add(Service(
          id: 'user_current',
          name: currentUser.name,
          category: currentUser.category,
          description: currentUser.bio,
          rating: 5.0, 
          imageUrl: currentUser.serviceImageUrl,
          distance: 0.0, 
          price: currentUser.price,
          phone: currentUser.phone,
          instagram: currentUser.instagram,
          facebook: currentUser.facebook,
        ));
      }

      displayedServices = allServices.where((service) {
        final matchesCategory = selectedCategory == 'Todos' || service.category == selectedCategory;
        final matchesSearch = service.name.toLowerCase().contains(_searchController.text.toLowerCase()) ||
            service.description.toLowerCase().contains(_searchController.text.toLowerCase());
        return matchesCategory && matchesSearch;
      }).toList();
      
      // Función 4: Ordenar por distancia (Sugerencias por ubicación)
      displayedServices.sort((a, b) => a.distance.compareTo(b.distance));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        title: Row(
          children: [
            GestureDetector(
              onTap: () {
                _tapCount++;
                if (_tapCount == 3) {
                  ThemeManager.toggleTheme();
                  _tapCount = 0;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        ThemeManager.themeMode.value == ThemeMode.dark 
                          ? 'Modo Oscuro activado' 
                          : 'Modo Claro activado'
                      ),
                      duration: const Duration(seconds: 1),
                    ),
                  );
                }
                // Resetear contador si no presiona más en 1 segundo
                _tapTimer?.cancel();
                _tapTimer = Timer(const Duration(milliseconds: 1000), () {
                  _tapCount = 0;
                });
              },
              child: const Icon(Icons.storefront, color: Colors.blueAccent),
            ),
            const SizedBox(width: 8),
            const Text('Service Market'),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_outline),
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfileScreen()),
              );
              _filterServices(); // Refrescar por si el usuario editó su perfil
            },
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(120),
          child: Column(
            children: [
              // Función 2: Barra de búsqueda refinada
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                child: Container(
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (_) => _filterServices(),
                    decoration: InputDecoration(
                      hintText: 'Buscar plomeros, electricistas...',
                      prefixIcon: const Icon(Icons.search, color: Colors.blueAccent),
                      filled: true,
                      fillColor: Theme.of(context).cardColor,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(vertical: 0),
                    ),
                  ),
                ),
              ),
              // Función 3: Filtros por categoría (Chips modernos)
              SizedBox(
                height: 45,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    final category = categories[index];
                    final isSelected = selectedCategory == category;
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: FilterChip(
                        label: Text(category),
                        selected: isSelected,
                        onSelected: (selected) {
                          setState(() {
                            selectedCategory = category;
                            _filterServices();
                          });
                        },
                        selectedColor: Theme.of(context).colorScheme.primary.withValues(alpha: 0.2),
                        checkmarkColor: Theme.of(context).colorScheme.primary,
                        labelStyle: TextStyle(
                          color: isSelected ? Theme.of(context).colorScheme.primary : Theme.of(context).textTheme.bodyMedium?.color,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                        backgroundColor: Theme.of(context).cardColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                          side: BorderSide(
                            color: isSelected ? Theme.of(context).colorScheme.primary : Theme.of(context).dividerColor,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.all(16.0),
                sliver: SliverToBoxAdapter(
                  child: Text(
                    'Servicios recomendados cerca de ti',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                sliver: displayedServices.isEmpty
                    ? const SliverFillRemaining(
                        child: Center(child: Text('No se encontraron servicios')),
                      )
                    : SliverList(
                        delegate: SliverChildBuilderDelegate(
                          (context, index) {
                            return ServiceCard(service: displayedServices[index]);
                          },
                          childCount: displayedServices.length,
                        ),
                      ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 100)),
            ],
          ),
          if (!currentUser.isProvider)
            Positioned(
              bottom: 20,
              right: 20,
              child: FloatingActionButton.extended(
                onPressed: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => EditProfileScreen()),
                  );
                  _filterServices();
                },
                icon: const Icon(Icons.add_business),
                label: const Text('Crear mi Servicio'),
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Colors.white,
              ),
            ),
        ],
      ),
    );
  }
}
