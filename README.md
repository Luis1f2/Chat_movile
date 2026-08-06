# App de Mensajería

Esta aplicación es el proyecto de evaluación de mensajería implementado en Flutter.

## Arquitectura

El proyecto sigue los siguientes principios de arquitectura y diseño:

- **Clean Architecture:** Separación en capas `data`, `domain` y `presentation` para garantizar que la lógica de negocio no dependa de los detalles de implementación de la UI o de acceso a datos.
- **Screaming Architecture:** La estructura de carpetas revela la intención de la aplicación organizando el código por features o módulos (`auth`, `friends`, `message`).
- **Vertical Slicing:** Cada funcionalidad (feature) es independiente e incluye todas las capas necesarias desde presentación hasta datos, permitiendo escalar modularmente.
- **MVVM (Model-View-ViewModel):** 
  - **Model:** Entidades, casos de uso y repositorios.
  - **View:** Páginas y Widgets de Flutter.
  - **ViewModel:** Providers (extienden de `ChangeNotifier`) que exponen el estado a la vista.

## Estructura de Carpetas

```text
lib/
├── core/
│   ├── constants/
│   │   └── api_constants.dart
│   └── http_client.dart
├── features/
│   ├── auth/
│   ├── friends/
│   └── message/
├── shared/
│   └── theme/
├── app.dart
├── injection_container.dart
└── main.dart
```

## Dependencias Principales

- `provider`: Manejo de estado inyectando los ViewModels.
- `http`: Cliente para consumir la API REST.

## Configuración

La URL base de la API está configurada usando variables de entorno de Dart (`--dart-define`).
Por defecto usa `http://10.0.2.2:8080` que es el localhost desde un emulador de Android.

Para cambiarla al ejecutar:
```bash
flutter run --dart-define=API_BASE_URL=http://tu-ip-o-dominio:8080
```

## Flujos Principales

1. **Flujo de Autenticación:** Permite login y registro. Una vez autenticado el estado se retiene en `AuthProvider` y se navega a `/friends`.
2. **Flujo de Amigos:** Lista las amistades actuales, solicitudes pendientes, y permite buscar usuarios para enviarles solicitud (demostrando `GET`, `POST`, `PUT`, `DELETE`).
3. **Flujo de Mensajes:** Desde un amigo se puede navegar al chat con ese usuario. El `senderId` se inyecta desde la sesión, evitando que el usuario deba escribirlo manualmente.

## Endpoints

- `POST /users/login` (Login)
- `POST /users` (Registro)
- `GET /users/search?username=...` (Buscar usuario)
- `GET /friendships` (Amigos aceptados)
- `GET /friendships/requests` (Solicitudes pendientes)
- `POST /friendships` (Enviar solicitud)
- `PUT /friendships/:id/accept` (Aceptar solicitud)
- `DELETE /friendships/:id` (Eliminar amigo o rechazar/cancelar solicitud)
- `GET /messages` (Consultar mensajes)
- `POST /messages` (Enviar mensaje)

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
