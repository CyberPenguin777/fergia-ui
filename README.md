# Fergía UI

Fergía muestra el consumo eléctrico de un contacto inteligente. Desde el teléfono se pueden revisar las lecturas y consultar recomendaciones de uso.

<p align="center">
  <img src="./assets/fergia-proyecto.jpg" alt="Prototipo físico y aplicación móvil de Fergía" width="460">
</p>

## Mi participación en InnovaTecNM

Diseñé e implementé la interfaz móvil en Flutter. El equipo trabajó por separado en el circuito y el servidor.

La demostración genera lecturas locales cada tres segundos mediante `MockConsumptionRepositoryImpl`. El botón de acceso abre el panel sin validar credenciales. El registro y la recuperación de contraseña son vistas de muestra.

## Capturas de la interfaz

| Inicio | Estadísticas | Insights | Historial | Configuración |
| :---: | :---: | :---: | :---: | :---: |
| <img src="./assets/capturas/01-inicio.png" alt="Pantalla de inicio de Fergía UI" width="160"> | <img src="./assets/capturas/02-estadisticas.png" alt="Pantalla de estadísticas de Fergía UI" width="160"> | <img src="./assets/capturas/03-insights.png" alt="Pantalla de insights de Fergía UI" width="160"> | <img src="./assets/capturas/04-historial.png" alt="Pantalla de historial de Fergía UI" width="160"> | <img src="./assets/capturas/05-configuracion.png" alt="Pantalla de configuración de Fergía UI" width="160"> |

## Diagrama del circuito (referencia del proyecto)

El hardware de referencia del equipo utiliza un **Wemos D1 Mini ESP32**, un medidor de energía **JSY-MK-194**, una pantalla **OLED 0.96" I2C (128×64)** y una fuente **MeanWell APV-8-5 (5 V)**.

![Diagrama del circuito de Fergía](./assets/circuito-fergia.png)

> **Advertencia de seguridad:** este diagrama trabaja con tensión de red eléctrica (CA), la cual puede ser muy peligrosa. Úsalo únicamente como referencia técnica y bajo tu propia responsabilidad.

## Descarga (APK)

[Descargar el APK de prueba](https://github.com/CyberPenguin777/fergia-ui/releases)

## Seguridad

Los campos de conexión en `settings_viewmodel.dart` conservan únicamente valores de ejemplo (`https://tu-servidor:8123` y `TU_TOKEN_DE_ACCESO`).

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
