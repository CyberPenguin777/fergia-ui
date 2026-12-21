# Fergía UI

Interfaz móvil desarrollada en Flutter para visualizar el consumo eléctrico, el historial de eventos y las recomendaciones de un contacto inteligente.

## Alcance del repositorio

Este repositorio contiene **únicamente la capa visual (frontend)**. La aplicación está diseñada para conectarse a un servidor externo (backend) encargado de recibir y servir las lecturas reales de los dispositivos; dicho backend no forma parte de este proyecto.

Para probar la interfaz de forma independiente, se incluye `MockConsumptionRepositoryImpl`, un repositorio en memoria que genera lecturas simuladas locales cada tres segundos.

## Seguridad

Se revisaron los archivos fuente antes de publicar: no hay credenciales, claves API ni datos personales reales. Los campos de conexión en `settings_viewmodel.dart` conservan únicamente valores de ejemplo (`https://tu-servidor:8123` y `TU_TOKEN_DE_ACCESO`).

## Arquitectura en `lib/`

- `main.dart`: punto de entrada con `MultiProvider` e inyección del repositorio de consumo.
- `core/theme/`: paleta de colores y tema oscuro (`app_colors.dart`, `app_theme.dart`).
- `domain/`: entidad de consumo y contrato abstracto del repositorio (`consumption_entity.dart`, `consumption_repository.dart`).
- `data/repositories/`: implementación simulada local (`mock_consumption_repository_impl.dart`).
- `presentation/viewmodels/`: estado de pantalla y configuración de conexión (`dashboard_viewmodel.dart`, `settings_viewmodel.dart`).
- `presentation/views/`: vistas principales (`login`, `dashboard`, `statistics`, `history`, `insights`, `add_meter`, `settings`, `main_scaffold`).
- `presentation/views/widgets/`: componentes reutilizables (`consumption_header`, `energy_chart`, `insight_banner`, `stats_overview_grid`).

## Cómo conectar un backend real

Implementa una clase que extienda `ConsumptionRepository` en `lib/data/repositories/`, consume la API o flujo de datos de tu servidor y sustituye `MockConsumptionRepositoryImpl` dentro del `Provider<ConsumptionRepository>` en `lib/main.dart`.

## Ejecución local

```bash
flutter create .
flutter pub get
flutter run
```
