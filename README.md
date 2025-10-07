# Counter App

Una aplicación Flutter moderna que implementa un contador con arquitectura limpia y manejo de estado usando BLoC.

## Características

- ✅ Incrementar contador
- ✅ Decrementar contador (no permite valores negativos)
- ✅ Resetear contador
- ✅ Interfaz moderna con Material Design 3
- ✅ Arquitectura limpia (Clean Architecture)
- ✅ Manejo de estado con BLoC/Cubit
- ✅ Tests unitarios y de widgets
- ✅ Tema personalizado

## Arquitectura

El proyecto sigue los principios de Clean Architecture:

```
lib/
├── core/
│   └── themes/           # Temas y estilos de la aplicación
├── features/
│   └── counter/
│       ├── data/         # Fuentes de datos (futuro)
│       ├── domain/       # Lógica de negocio (futuro)
│       └── presentation/ # UI y manejo de estado
│           ├── cubit/    # BLoC/Cubit para manejo de estado
│           ├── pages/    # Páginas de la aplicación
│           └── widgets/  # Widgets reutilizables
└── main.dart
```

## Tecnologías Utilizadas

- **Flutter**: Framework de desarrollo
- **BLoC/Cubit**: Manejo de estado
- **Equatable**: Comparación de objetos
- **Material Design 3**: Sistema de diseño

## Instalación y Ejecución

1. Clona el repositorio
2. Instala las dependencias:
   ```bash
   flutter pub get
   ```
3. Ejecuta la aplicación:
   ```bash
   flutter run
   ```

## Tests

Ejecuta todos los tests:
```bash
flutter test
```

El proyecto incluye:
- Tests unitarios para el Cubit
- Tests de widgets para la UI
- Cobertura completa de funcionalidades

## Análisis de Código

Verifica la calidad del código:
```bash
flutter analyze
```

## Estructura del Estado

El estado del contador se maneja mediante un `CounterCubit` que emite estados inmutables:

```dart
class CounterState extends Equatable {
  final int counter;
  // ...
}
```

## Funcionalidades del Contador

- **Incrementar**: Aumenta el contador en 1
- **Decrementar**: Disminuye el contador en 1 (mínimo 0)
- **Reset**: Reinicia el contador a 0

Los botones se deshabilitan automáticamente cuando no son aplicables (ej: decrementar en 0).
