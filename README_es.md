# Rick and Morty App

Una aplicación Flutter que se integra con la API de Rick and Morty para mostrar personajes y permite a los usuarios guardar sus favoritos con nombres personalizados.

# POR Jean Paul Mosquera Arevalo

## Características

-   **Lista de Personajes**: Navega por los personajes de la serie con desplazamiento infinito.
-   **Búsqueda**: Filtra personajes por nombre.
-   **Favoritos**: Guarda tus personajes favoritos localmente usando Hive.
-   **Nombres Personalizados**: Asigna apodos personalizados a tus personajes favoritos.
-   **Soporte Offline**: Caché de personajes con Hive.
-   **Internacionalización (i18n)**: Soporte para Inglés y Español.
-   **Selector de Idioma**: Cambia de idioma dinámicamente desde la pantalla principal.
-   **Selector de Tema**: Cambia entre modo Claro y Oscuro.
-   **Filtrado Avanzado**: Filtra personajes por Estado y Género.
-   **Compartir en Redes Sociales**: Comparte detalles de los personajes con amigos.
-   **Animaciones**: Transiciones de página suaves y animaciones hero.
-   **Diseño Responsivo**: Diseños optimizados para Móvil (Lista) y Escritorio (Cuadrícula).
-   **Modo Oscuro**: Tematizado con los colores de Rick y Morty.

## Arquitectura

Este proyecto sigue los principios de **Clean Architecture**:

-   **Capa de Dominio**: Entidades, Casos de Uso, Interfaces de Repositorio.
-   **Capa de Datos**: Modelos, Fuentes de Datos (Remota/Local), Implementaciones de Repositorio.
-   **Capa de Presentación**: Páginas, Widgets, Cubits (Gestión de Estado).

## Stack Tecnológico

-   **Flutter**: Framework de UI.
-   **Flutter Bloc (Cubit)**: Gestión de Estado.
-   **Dio**: Cliente HTTP.
-   **Hive**: Base de Datos Local.
-   **GoRouter**: Navegación.
-   **GetIt**: Inyección de Dependencias.
-   **CachedNetworkImage**: Caché de Imágenes.

## Prerrequisitos

-   **Flutter SDK**: 3.29.0 o superior (Dart SDK 3.9.2+)

## Decisiones Técnicas

### Arquitectura: Clean Architecture
El proyecto sigue los principios de **Clean Architecture** para asegurar la separación de responsabilidades, escalabilidad y testabilidad.
-   **Capa de Dominio**: Contiene la lógica de negocio (Entidades, Casos de Uso, Interfaces de Repositorio). Es completamente independiente de librerías externas.
-   **Capa de Datos**: Maneja la recuperación de datos (llamadas a API, Almacenamiento Local) y la implementación de repositorios. Convierte datos crudos (Modelos) en objetos de dominio (Entidades).
-   **Capa de Presentación**: Gestiona la UI y el Estado. Interactúa con la capa de Dominio a través de Casos de Uso.

### Gestión de Estado: Flutter BLoC (Cubit)
Elegimos **Cubit** (de `flutter_bloc`) por su simplicidad y efectividad en la gestión del estado.
-   **Previsibilidad**: Los cambios de estado son explícitos y fáciles de rastrear.
-   **Separación**: Los componentes de UI son puramente reactivos y no contienen lógica de negocio.
-   **Testing**: Los Cubits son fácilmente testables ya que emiten un flujo de estados.

### Navegación: GoRouter
**GoRouter** fue seleccionado por sus capacidades de enrutamiento declarativo.
-   **Deep Linking**: Soporta navegación directa a pantallas específicas (ej. `/api-list/detail`).
-   **Transiciones de Página**: Simplifica la implementación de animaciones personalizadas (Slide, Fade).
-   **Manejo de Parámetros**: Fácil paso de objetos y parámetros entre rutas.

### Networking: Dio
**Dio** se utiliza sobre el paquete estándar `http` por sus características avanzadas.
-   **Interceptores**: Permite el manejo global de errores y modificación de peticiones.
-   **Facilidad de Uso**: API simplificada para manejar parámetros de consulta y serialización JSON.
-   **Robustez**: Mejor manejo de tiempos de espera y errores de conexión.

### Almacenamiento Local: Hive
**Hive** se utiliza para persistir personajes favoritos.
-   **Rendimiento**: Base de datos clave-valor extremadamente rápida, ideal para dispositivos móviles.
-   **NoSQL**: Almacenamiento flexible sin esquema que se mapea bien a objetos Dart.
-   **Ligero**: Sobrecarga mínima comparada con SQLite.

### Diseño UI/UX
-   **Material 3**: Implementa las últimas guías de Material Design para un aspecto moderno y cohesivo.
-   **Diseños Responsivos**: Utiliza `SliverGrid` y `SliverList` para adaptar automáticamente la UI a pantallas de Móvil (Retrato) y Escritorio/Tablet (Paisaje).
-   **Animaciones**:
    -   **Hero**: Proporciona continuidad visual al transicionar entre vistas de lista y detalle.
    -   **SlideTransition**: Transiciones de página personalizadas añaden una sensación nativa y pulida.
-   **Feedback**: Elementos interactivos (botones, tarjetas) proporcionan retroalimentación visual inmediata (ondas, cambios de elevación).

### Internacionalización (i18n)
-   **Estandarización**: Utiliza `flutter_localizations` y archivos ARB.
-   **Escalabilidad**: Agregar nuevos idiomas es tan simple como crear un nuevo archivo `.arb`.
-   **Contexto**: Todo el texto visible para el usuario se extrae, asegurando una experiencia consistente entre locales.

## Comenzando

1.  **Clonar el repositorio**:
    ```bash
    git clone <repository-url>
    cd rick_and_morty_app
    ```

2.  **Inicializar el proyecto**:
    Ejecuta el script de inicialización para instalar dependencias y generar el código necesario:
    ```bash
    ./init.sh
    ```

3.  **Correr la app**:
    ```bash
    flutter run
    ```

## Generación de Código

Este proyecto usa `build_runner` para los adaptadores de Hive. Si modificas los modelos, ejecuta:

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

## Localización

Para generar archivos de localización después de modificar los archivos `.arb`, ejecuta:

```bash
flutter gen-l10n
```
