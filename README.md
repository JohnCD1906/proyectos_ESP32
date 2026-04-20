# on_off_LEDs

> Proyecto ESP32 con ESP-IDF — Alterna dos LEDs en GPIO2 y GPIO16 cada 2 segundos.

---

## Descripción

Proyecto base desarrollado con el framework oficial **ESP-IDF** de Espressif sobre **FreeRTOS**.  
Demuestra el uso de GPIOs como salida digital con temporización no bloqueante mediante `vTaskDelay`.

---

## Hardware

| Componente       | Detalle              |
|------------------|----------------------|
| Microcontrolador | ESP32                |
| LEDs             | 2x LED               |
| Resistencias     | 2x 220Ω – 330Ω       |
| Conexión         | USB ↔ Puerto serie   |

### Diagrama de conexión

```
ESP32 GPIO2  ──► 220Ω ──► LED1 ──► GND
ESP32 GPIO16 ──► 220Ω ──► LED2 ──► GND
```

---

## Requisitos de software

| Herramienta | Versión recomendada |
|-------------|---------------------|
| ESP-IDF     | v6.x                |
| Python      | 3.12+               |
| SO          | Linux / WSL / macOS |

---

## Configuración del entorno ESP-IDF

> **Hacer esto una sola vez por instalación.**

```bash
# 1. Clonar ESP-IDF
mkdir ~/esp && cd ~/esp
git clone --recursive https://github.com/espressif/esp-idf.git
cd esp-idf
./install.sh esp32

# 2. Exportar variables (repetir en cada terminal nueva)
. ~/esp/esp-idf/export.sh
```

> ⚠️ El `. ` (punto + espacio) al inicio del comando export es **obligatorio**.

---

## Flujo de trabajo para cualquier proyecto ESP-IDF

Estos son los comandos base que aplican a **todos** los proyectos con este framework:

```bash
# Exportar entorno (cada vez que abres una terminal nueva)
. ~/esp/esp-idf/export.sh

# Crear proyecto nuevo
idf.py create-project nombre_proyecto
cd nombre_proyecto

# Configurar chip objetivo
idf.py set-target esp32          # opciones: esp32s2, esp32s3, esp32c3, etc.

# (Opcional) Menú de configuración avanzada
idf.py menuconfig

# Compilar
idf.py build

# Verificar puerto USB
ls /dev/ttyUSB*

# Flashear
idf.py -p /dev/ttyUSB0 flash

# Monitor serial
idf.py -p /dev/ttyUSB0 monitor

# Flash + monitor en un solo comando
idf.py -p /dev/ttyUSB0 flash monitor

# Limpiar build (compilación desde cero)
idf.py fullclean
```

> Para salir del monitor serial: **Ctrl + ]**

---

## Clonar y ejecutar este proyecto

```bash
git clone <URL_DEL_REPO>
cd on_off_LEDs

. ~/esp/esp-idf/export.sh
idf.py set-target esp32
idf.py build
idf.py -p /dev/ttyUSB0 flash monitor
```

---

## Estructura del proyecto

```
on_off_LEDs/
├── main/
│   ├── CMakeLists.txt
│   └── on_off_LEDs.c       # Código principal
├── CMakeLists.txt
├── sdkconfig               # Generado por menuconfig (no editar a mano)
└── README.md
```

> En ESP-IDF el código fuente vive en `main/<nombre_proyecto>.c`, no en la raíz del proyecto.

---

## Código fuente

```c
#include <stdio.h>
#include "freertos/FreeRTOS.h"
#include "freertos/task.h"
#include "driver/gpio.h"

#define LED_PIN 2
#define GPIO16  16

void app_main(void){
    gpio_set_direction(LED_PIN, GPIO_MODE_OUTPUT);
    gpio_set_direction(GPIO16,  GPIO_MODE_OUTPUT);
    int ON = 0;
    while(true){
        printf("Cambia estado del LED cada dos segundos...\n");
        ON = !ON;
        gpio_set_level(LED_PIN,  ON);
        gpio_set_level(GPIO16,  !ON);
        vTaskDelay(pdMS_TO_TICKS(2000));
    }
}
```

---

## Salida esperada en el monitor

```
I (281) main_task: Calling app_main()
Cambia estado del LED cada dos segundos...
Cambia estado del LED cada dos segundos...
Cambia estado del LED cada dos segundos...
```

---

## Notas importantes

- **`vTaskDelay(pdMS_TO_TICKS(ms))`** es la forma correcta de hacer delays en ESP-IDF. Cede el CPU al scheduler de FreeRTOS en lugar de bloquearlo — nunca usar `Sleep()` o `usleep()` en proyectos FreeRTOS.
- El **GPIO2** en muchos módulos ESP32 está conectado al LED azul integrado de la placa.
- No tener ningún monitor serial abierto al momento de flashear — bloquea el puerto.
- Si `idf.py` no se reconoce en la terminal, ejecutar primero `. ~/esp/esp-idf/export.sh`.
- El archivo `sdkconfig` es generado automáticamente por `menuconfig` o `build`. No editarlo manualmente.
