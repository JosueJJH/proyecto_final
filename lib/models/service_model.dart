class ServiceReview {
  final String userName;
  final String comment;
  final double rating;
  final DateTime date;

  ServiceReview({
    required this.userName,
    required this.comment,
    required this.rating,
    required this.date,
  });
}

class Service {
  final String id;
  final String name;
  final String category;
  final String description;
  double rating;
  final String imageUrl;
  final double distance;
  final double price;
  final String phone;
  final String instagram;
  final String facebook;
  List<ServiceReview> reviews;

  Service({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.rating,
    required this.imageUrl,
    required this.distance,
    required this.price,
    this.phone = '811-000-0000',
    this.instagram = '@profesional_ejemplo',
    this.facebook = 'facebook.com/profesional',
    List<ServiceReview>? reviews,
  }) : reviews = reviews ?? [];

  void addReview(ServiceReview review) {
    reviews.add(review);
    double totalRating = 0;
    for (var r in reviews) {
      totalRating += r.rating;
    }
    rating = double.parse((totalRating / reviews.length).toStringAsFixed(1));
  }
}

final List<Service> dummyServices = [
  Service(
    id: '1',
    name: 'Juan Pérez - Plomería Experta',
    category: 'Plomería',
    description: 'Especialista en fugas, instalaciones y mantenimiento de tuberías.',
    rating: 4.8,
    imageUrl: 'https://img.freepik.com/foto-gratis/fontanero-trabajando-cliente_23-2148739130.jpg',
    distance: 1.2,
    price: 250.0,
    phone: '811-234-5678',
    reviews: [
      ServiceReview(userName: 'Carlos G.', comment: 'Excelente trabajo, muy puntual.', rating: 5, date: DateTime.now()),
    ],
  ),
  Service(
    id: '2',
    name: 'María García - Limpieza Profunda',
    category: 'Limpieza',
    description: 'Limpieza de oficinas y hogares. Productos ecológicos incluidos.',
    rating: 4.5,
    imageUrl: 'https://img.freepik.com/foto-gratis/mujer-limpiando-casa_23-2148520990.jpg',
    distance: 3.5,
    price: 150.0,
  ),
  Service(
    id: '3',
    name: 'Electri-Fast - Electricidad',
    category: 'Electricidad',
    description: 'Reparaciones eléctricas urgentes, cortocircuitos y cableado nuevo.',
    rating: 4.9,
    imageUrl: 'https://img.freepik.com/foto-gratis/electricista-trabajando-casa_23-2148754160.jpg',
    distance: 0.8,
    price: 300.0,
  ),
  Service(
    id: '4',
    name: 'Ana Torres - Jardinería Artística',
    category: 'Hogar',
    description: 'Diseño de jardines modernos, poda estética y mantenimiento integral.',
    rating: 4.2,
    imageUrl: 'https://img.freepik.com/foto-gratis/jardinero-trabajando-jardin_23-2148905220.jpg',
    distance: 5.4,
    price: 200.0,
  ),
  Service(
    id: '5',
    name: 'Carlos Ruiz - Pintura y Acabados',
    category: 'Hogar',
    description: 'Pintura de interiores y exteriores con acabados de alta calidad.',
    rating: 4.7,
    imageUrl: 'https://img.freepik.com/foto-gratis/pintor-trabajando-casa_23-2148813214.jpg',
    distance: 2.1,
    price: 450.0,
  ),
  Service(
    id: '6',
    name: 'Soporte Técnico PC - Alberto',
    category: 'Otros',
    description: 'Reparación de laptops, formateo, eliminación de virus y optimización.',
    rating: 4.6,
    imageUrl: 'https://img.freepik.com/foto-gratis/tecnico-reparando-computadora_23-2148419163.jpg',
    distance: 4.0,
    price: 350.0,
  ),
  Service(
    id: '7',
    name: 'Mecánica Express - Roberto',
    category: 'Otros',
    description: 'Mantenimiento preventivo, cambio de aceite y frenos a domicilio.',
    rating: 4.4,
    imageUrl: 'https://img.freepik.com/foto-gratis/mecanico-reparando-coche_23-2148332563.jpg',
    distance: 6.2,
    price: 500.0,
  ),
  Service(
    id: '8',
    name: 'Lucía - Cuidado de Mascotas',
    category: 'Otros',
    description: 'Paseos diarios y cuidado de mascotas en casa cuando sales de viaje.',
    rating: 4.9,
    imageUrl: 'https://img.freepik.com/foto-gratis/mujer-jugando-perro_23-2148520970.jpg',
    distance: 1.5,
    price: 120.0,
  ),
  Service(
    id: '9',
    name: 'Tutorías de Matemáticas - Prof. Luis',
    category: 'Otros',
    description: 'Regularización para primaria y secundaria. Álgebra, Geometría y Cálculo.',
    rating: 4.8,
    imageUrl: 'https://img.freepik.com/foto-gratis/estudiante-aprendiendo-matematicas_23-2148756530.jpg',
    distance: 3.2,
    price: 180.0,
    phone: '811-333-4444',
    instagram: '@mate_profe',
  ),
  Service(
    id: '10',
    name: 'Chef a Domicilio - Elena',
    category: 'Otros',
    description: 'Cenas privadas, eventos pequeños y preparación de comida saludable para la semana.',
    rating: 5.0,
    imageUrl: 'https://img.freepik.com/foto-gratis/chef-cocinando-cocina_23-2148813214.jpg',
    distance: 0.9,
    price: 600.0,
    instagram: '@elena_cocina',
  ),
];
