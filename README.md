# Service Marketplace App 🛠️

Proyecto final para la materia de Desarrollo de Aplicaciones (Semestre 6). Esta aplicación es un Marketplace de servicios locales que conecta a profesionales con clientes de manera real y eficiente.

## 🚀 Funciones Principales (Implementación Completa)

Para cumplir estrictamente con los requisitos de la materia, la app incluye:

1.  **Gestión de Acceso (Login/Registro):** Sistema funcional para que los usuarios creen su cuenta y accedan a la plataforma.
2.  **Marketplace con Filtros y Búsqueda:** Catálogo dinámico que permite filtrar por categorías (Plomería, Electricidad, etc.) y buscar servicios específicos en tiempo real.
3.  **Perfil de Prestador Personalizable:** El usuario puede configurar su nombre de negocio, descripción, precio y subir sus propias imágenes (vía URL) para promocionar su trabajo.
4.  **Integración de Contacto Real (WhatsApp y Redes):** Los botones de contacto abren directamente la aplicación de WhatsApp, Instagram o Facebook del profesional.
5.  **Sistema de Reputación (Reseñas y Estrellas):** Los clientes pueden calificar con estrellas y dejar comentarios. La app recalcula la calificación promedio del profesional automáticamente.
6.  **Ubicación Sugerida:** Algoritmo que ordena los servicios basándose en la proximidad al usuario.

## 📂 Estructura del Proyecto
- `lib/models/`: `service_model.dart` (Datos y lógica de reseñas), `user_model.dart` (Perfil del usuario).
- `lib/screens/`: Pantallas de Login, Registro, Marketplace (Home), Detalles, Perfil y Edición.
- `lib/widgets/`: `service_card.dart` (Componente visual de la tarjeta de servicio).

## 🛠️ Instalación y Configuración
1. Clonar el repositorio.
2. **IMPORTANTE:** Ejecutar `flutter pub get` en la terminal para instalar la dependencia `url_launcher` (necesaria para WhatsApp).
3. Conectar un dispositivo o emulador.
4. Ejecutar `flutter run`.

## 📱 Requisitos del Sistema
- **Android:** API 21+ (Configurado con `queries` para Android 11+).
- **iOS:** Configurado con `LSApplicationQueriesSchemes` para apertura de apps externas.
- **Flutter:** 3.10.0 o superior.

---

### 📝 Guía para la Compañera de Equipo (Documentación)
- **Idea del Proyecto:** Marketplace de servicios para eliminar intermediarios y facilitar el contacto directo a través de herramientas que el usuario ya usa (WhatsApp/Redes Sociales).
- **Manual de Usuario:** 
    1. **Entrada:** Pantalla de Login/Registro.
    2. **Exploración:** Uso de la barra de búsqueda y filtros superiores.
    3. **Contacto:** Al entrar a un servicio, tocar el botón verde de WhatsApp para abrir la conversación real.
    4. **Calificación:** Sección de reseñas para construir confianza en la comunidad.
- **Evidencia:** Todos los botones de la interfaz son reactivos y cumplen una función lógica en el flujo de la app.
