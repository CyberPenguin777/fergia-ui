# Fergía UI

Interfaz móvil desarrollada en Flutter para **InnovaTecNM**, diseñada para visualizar el consumo eléctrico, el historial de eventos y las recomendaciones de un contacto inteligente.

<p align="center">
  <img src="./assets/fergia-proyecto.jpg" alt="Prototipo físico y aplicación móvil de Fergía" width="460">
</p>

## Alcance y participación

Este repositorio contiene **únicamente la capa visual (frontend)**. Mi participación en el proyecto se limitó al **diseño visual y la implementación de la interfaz móvil en Flutter**: no realicé el armado físico, la soldadura del circuito ni el desarrollo del servidor (backend).

La aplicación está preparada para conectarse a un servidor externo encargado de recibir y servir las lecturas reales de los dispositivos; dicho backend no está disponible en este repositorio.

Para probar la interfaz de forma independiente, se incluye `MockConsumptionRepositoryImpl`, un repositorio en memoria que genera lecturas simuladas locales cada tres segundos.

Además, **la pantalla de inicio de sesión (`LoginView`) no está activa ni conectada a autenticación**: funciona únicamente como vista demostrativa (el botón de acceso navega directo al panel sin validar credenciales, y las opciones de recuperación de contraseña, registro y acceso con cuentas externas no tienen lógica conectada).

## Capturas de la interfaz

| Inicio | Estadísticas | Insights | Historial | Configuración |
| :---: | :---: | :---: | :---: | :---: |
| <img src="./assets/capturas/01-inicio.png" alt="Pantalla de inicio de Fergía UI" width="160"> | <img src="./assets/capturas/02-estadisticas.png" alt="Pantalla de estadísticas de Fergía UI" width="160"> | <img src="./assets/capturas/03-insights.png" alt="Pantalla de insights de Fergía UI" width="160"> | <img src="./assets/capturas/04-historial.png" alt="Pantalla de historial de Fergía UI" width="160"> | <img src="./assets/capturas/05-configuracion.png" alt="Pantalla de configuración de Fergía UI" width="160"> |

## Diagrama del circuito (referencia del proyecto)

El hardware de referencia del equipo utiliza un **Wemos D1 Mini ESP32**, un medidor de energía **JSY-MK-194**, una pantalla **OLED 0.96" I2C (128×64)** y una fuente **MeanWell APV-8-5 (5 V)**.

![Diagrama del circuito de Fergía](./assets/circuito-fergia.png)

> **Advertencia de seguridad:** este diagrama trabaja con tensión de red eléctrica (CA), la cual puede ser muy peligrosa. Úsalo únicamente como referencia técnica y bajo tu propia responsabilidad.

## Descarga (APK)

Puedes descargar el APK **release** (`v1.1.0`, ~48 MB, compilado con GitHub Actions desde el código limpio) en la sección de [Releases](https://github.com/CyberPenguin777/fergia-ui/releases). Incluye datos simulados locales para explorar todas las vistas sin servidor backend.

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
