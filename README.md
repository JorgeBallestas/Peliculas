# Peliculas App

## Descripcion
Aplicacion movil desarrollada en Flutter que consume la API de The Movie Database (TMDB) para mostrar informacion de peliculas actualmente en cartelera. La aplicacion permite visualizar detalles de cada pelicula, incluyendo sinopsis, puntuacion y un carrusel interactivo.

## Caracteristicas Principales
- Visualizacion de peliculas en cartelera
- Carrusel de peliculas con reproduccion automatica
- Lista horizontal de peliculas
- Pantalla de detalles con informacion completa
- Buscador de peliculas (en desarrollo)
- Interfaz responsive y animaciones

## Stack Tecnologico
- **Framework:** Flutter
- **Lenguaje:** Dart
- **Gestion de Estado:** Provider
- **Consumo de API:** HTTP
- **API Externa:** The Movie Database (TMDB)
- **Componentes UI:** Card Swiper, FadeInImage

## Estructura del Proyecto
lib/
├── main.dart # Punto de entrada de la aplicacion
├── models/
│ └── movie.dart # Modelo de datos de pelicula
├── providers/
│ └── movies_providers.dart # Provider para gestionar el estado de las peliculas
├── screens/
│ ├── home_screen.dart # Pantalla principal
│ ├── details_screen.dart # Pantalla de detalles de pelicula
│ └── look_for_scrren.dart # Pantalla de busqueda
├── theme/
│ └── app_theme.dart # Configuracion del tema de la aplicacion
├── widgets/
│ ├── card_swiper.dart # Widget del carrusel de peliculas
│ └── movie_slider.dart # Widget del slider horizontal de peliculas
└── routes/
├── routes.dart # Definicion de rutas
└── routes_barril.dart # Exportacion centralizada de modulos

text

## Modelo de Datos

### Movie

| Propiedad | Tipo | Descripcion |
|-----------|------|-------------|
| id | int | Identificador unico de la pelicula |
| title | String | Titulo de la pelicula |
| originalTitle | String | Titulo original |
| overview | String | Sinopsis de la pelicula |
| posterPath | String | Ruta del poster |
| backdropPath | String | Ruta del fondo de pantalla |
| voteAverage | double | Puntuacion promedio |
| releaseDate | String | Fecha de lanzamiento |
| popularity | double | Popularidad |
| adult | bool | Contenido para adultos |
| genreIds | List<int> | Lista de IDs de generos |

## Requisitos Previos

- Flutter SDK 3.0 o superior
- Dart 3.0 o superior
- Dispositivo o emulador Android/iOS
- Conexion a internet

## Instalacion

```bash
# Clonar el repositorio
git clone [url-del-repositorio]
cd peliculas

# Obtener dependencias
flutter pub get

# Ejecutar la aplicacion
flutter run
Dependencias Principales
yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.0.0      # Gestion de estado
  http: ^1.0.0           # Consumo de API
  card_swiper: ^3.0.0    # Widget de carrusel
Configuracion de API

La aplicacion utiliza la API de The Movie Database. La clave API esta configurada en movies_providers.dart:

dart
final String _apiKey = 'tu_apikey_de_tu_cuneta_de _the-movie-database';
final String _baseUrl = 'api.themoviedb.org';
final String _language = 'en-US';

Pantallas de la Aplicacion

HomeScreen
Pantalla principal que muestra dos secciones:

Carrusel de peliculas con reproduccion automatica

Lista horizontal de peliculas en cartelera

DetailsScreen
Pantalla de detalles que muestra:

Imagen de fondo (backdrop)

Poster de la pelicula

Titulo y titulo original

Puntuacion

Sinopsis completa

Lista de actores (en desarrollo)

LookForScreen
Pantalla de busqueda (funcionalidad en desarrollo)

Navegacion
La aplicacion utiliza el sistema de rutas de Flutter:

Ruta	Pantalla	Descripcion

/	HomeScreen	Pantalla principal

details	DetailsScreen	Detalles de la pelicula

look	LookForScreen	Buscador de peliculas

Flujo de Trabajo

Al iniciar, MoviesProvider se inicializa y carga las peliculas desde la API

Los datos se almacenan en onDisplayMovies

La UI escucha los cambios mediante notifyListeners()

Al hacer clic en una pelicula, se navega a DetailsScreen pasando el objeto Movie como argumento

Comandos Utiles

# Limpiar cache de Flutter
flutter clean

# Obtener dependencias nuevamente
flutter pub get

# Construir APK
flutter build apk

# Construir iOS
flutter build ios

Mejoras Pendientes
Implementar busqueda de peliculas

Agregar listado de actores real desde la API

Implementar paginacion en el listado

Agregar filtros por genero

Implementar cache de imagenes

Agregar soporte para peliculas populares y proximos estrenos

Autor
Jorge Alberto Ballestas Morales

Perfil: Estudiante de Analisis y Desarrollo de Software - SENA

Correo Electronico: ballestasjorge66@gmail.com

Licencia
Proyecto de uso academico y educativo.

Peliculas App
Version: 1.0 | Aplicacion desarrollada con Flutter y TMDB API