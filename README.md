# App de Mensajería

Esta aplicación es el proyecto de evaluación de mensajería implementado en Flutter, ahora integrado con la API Go real en producción.

## Arquitectura

El proyecto sigue los siguientes principios de arquitectura y diseño:

- **Clean Architecture:** Separación en capas `data`, `domain` y `presentation` para garantizar que la lógica de negocio no dependa de los detalles de implementación de la UI o de acceso a datos.
- **Screaming Architecture:** La estructura de carpetas revela la intención de la aplicación organizando el código por features o módulos (`auth`, `friends`, `message`).
- **Vertical Slicing:** Cada funcionalidad (feature) es independiente e incluye todas las capas necesarias desde presentación hasta datos, permitiendo escalar modularmente.
- **MVVM (Model-View-ViewModel):** 
  - **Model:** Entidades, casos de uso y repositorios.
  - **View:** Páginas y Widgets de Flutter.
  - **ViewModel:** Providers (extienden de `ChangeNotifier`) que exponen el estado a la vista.

## API y Configuración

La aplicación consume la API real desplegada en Render:
**API Desplegada:** `https://api-chat-h1dr.onrender.com`

La URL base de la API está configurada usando variables de entorno de Dart (`--dart-define`).

Para ejecutar con la URL predeterminada o sobrescribirla:
```bash
flutter run --dart-define=API_BASE_URL=https://api-chat-h1dr.onrender.com
```

### JWT y Authorization
La aplicación guarda el JSON Web Token (JWT) devuelto tras un inicio de sesión exitoso. Para todas las rutas protegidas, el cliente HTTP inyecta de forma automática el header:
`Authorization: Bearer <token>`

## Flujos Principales

1. **Flujo de Autenticación:** Permite login y registro. Una vez autenticado, el token JWT se guarda en memoria mediante `AuthSessionStore` y se navega a `/friends`.
2. **Flujo de Contactos:** Lista directamente a los contactos del usuario. Permite buscar usuarios en la red global de la API por su `username` y agregarlos como contactos de forma directa (sin solicitudes pendientes).
3. **Flujo de Mensajes:** Desde un contacto se puede navegar a una conversación con ese usuario. No es necesario enviar el `sender_id`, ya que la API lo extrae del JWT de forma segura.

## Endpoints Consumidos

**Públicos:**
- `POST /users/login` (Login)
- `POST /users` (Registro)

**Protegidos (Requieren JWT):**
- `GET /users/search?username=...` (Buscar usuario en la red)
- `GET /contacts` (Lista de contactos del usuario actual)
- `POST /contacts` (Agregar contacto enviando `contact_user_id`)
- `DELETE /contacts/:id` (Eliminar contacto usando su ID de registro)
- `GET /messages/conversation/:contactUserId` (Consultar conversación con un contacto)
- `POST /messages` (Enviar mensaje enviando `receiver_id` y `content`)

## Comandos Útiles

Ejecutar pruebas:
```bash
flutter test
```

Analizar código:
```bash
flutter analyze
```

Formatear código:
```bash
dart format .
```
