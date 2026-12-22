# Especificación del prototipo para implementar en Flutter (MVVM)

Todo lo de este documento sale del código del prototipo, copiado en [fuente/project/](fuente/project/). Lo que el prototipo no define está marcado como **PENDIENTE**. No se ha inventado nada.

## 0. Avisos antes de empezar

1. **Nombre.** El prototipo usa la marca "nova" en pantalla (y "Nova app de finanzas" como título del lienzo). **Decisión: la marca final es "PrimerPaso".** En esta especificación todo texto visible que decía "nova" o "Nova" pasa a "PrimerPaso". Los archivos de [fuente/project/](fuente/project/) quedan sin cambios (son el original) y conservan "nova". **PENDIENTE:** el dominio del enlace de cobro (`nova.me/...`), el logotipo (hoy solo texto) y si el asistente también se llama "PrimerPaso" (supuesto aplicado aquí).
2. **Página `#page-dcb81aee8d83`.** El índice del prototipo ([canvas.json](fuente/project/canvas.json)) tiene `"pages": []`, así que no existe ninguna página con ese id. Se tomó el lienzo completo: 25 pantallas en 5 filas.
3. **Formato original.** Es un lienzo de diseño. Cada pantalla es un archivo `.dc.html` de 390×844 px con CSS en línea. Es HTML con un script de estado muy pequeño (`class Component extends DCLogic`). La plantilla usa `<sc-for>`, `<sc-if>` y `{{hueco}}`. Las pantallas llevan `<script src="./support.js">`, que es el runtime del editor y no se incluye. Sirve para leer el diseño; no está pensado para ejecutarse suelto.
4. **Recursos gráficos.** No hay imágenes, fotos, logos ni fuentes subidos. Los íconos son SVG en línea (viewBox 24, trazo 2, `stroke-linecap/linejoin: round`, estilo Feather/Lucide), y la marca es solo texto. Hay cuatro gráficos en SVG: el gráfico de tasa de cambio, el de cartera, el anillo de meta y el QR (sección 5.4). Las fuentes vienen de Google Fonts.
5. **Capturas: no se exportaron.** No hay navegador ni emulador disponible en esta sesión. **PENDIENTE:** exportarlas desde el lienzo con *Share › Export › PNG* (una por pantalla). Guardarlas en `docs/prototipo/capturas/<Archivo>.png`.
6. **Estados de carga, error y validación.** El prototipo **casi no los tiene** (ver sección 3). Donde no existen se marca PENDIENTE.

## 1. Código fuente (rutas)

Carpeta: `docs/prototipo/fuente/project/`

| Archivo | Título en el lienzo | Fila |
|---|---|---|
| `canvas.json` | Índice: posiciones, títulos, orden | — |
| `Bienvenida.dc.html` | Bienvenida | Acceso |
| `Registro.dc.html` | Crear cuenta | Acceso |
| `Codigo.dc.html` | Verificación | Acceso |
| `Pin.dc.html` | Desbloqueo con PIN | Acceso |
| `Main.dc.html` | Inicio | Principal |
| `Analisis.dc.html` | Análisis y metas | Principal |
| `Enviar.dc.html` | Enviar dinero | Principal |
| `Tarjeta.dc.html` | Tarjetas y seguridad | Principal |
| `Cuenta.dc.html` | Cuenta en dólares | Dinero |
| `Movimiento.dc.html` | Detalle de movimiento | Dinero |
| `Anadir.dc.html` | Añadir dinero | Dinero |
| `Cambio.dc.html` | Cambiar divisas | Dinero |
| `EnvioOk.dc.html` | Envío completado | Dinero |
| `Cobrar.dc.html` | Cobrar con QR | Dinero |
| `Meta.dc.html` | Meta de ahorro | Crecer y ajustes |
| `Inversiones.dc.html` | Inversiones | Crecer y ajustes |
| `Asistente.dc.html` | Asistente PrimerPaso | Crecer y ajustes |
| `Notificaciones.dc.html` | Notificaciones | Crecer y ajustes |
| `Perfil.dc.html` | Perfil | Crecer y ajustes |
| `Ajustes.dc.html` | Ajustes | Crecer y ajustes |
| `Prestamos.dc.html` | Préstamos y créditos | Préstamos |
| `PrestamoSim.dc.html` | Simulador | Préstamos |
| `PrestamoRevisar.dc.html` | Revisar y firmar | Préstamos |
| `PrestamoOk.dc.html` | Préstamo aprobado | Préstamos |
| `MiPrestamo.dc.html` | Mi préstamo | Préstamos |

## 2. Pantallas y pantalla inicial

25 pantallas. Todas tienen `is_interactive: true`, 390×844, borde redondeado de 44.

**Primera pantalla.** El prototipo no declara una. `launch` es `{"view":"canvas"}`, que abre el lienzo completo, y `order[0]` es `Main.dc.html`. El flujo lógico empieza en la fila "Acceso" con **Bienvenida**. El PIN sirve para volver a entrar (Bienvenida → "Ya tengo cuenta" → Pin).
**PENDIENTE:** confirmar la regla de arranque real. Una propuesta razonable es "sin sesión → Bienvenida; con sesión → Pin → Inicio". Es una propuesta, el prototipo no la define.

### Mapa de navegación (según los `href`)

```
Bienvenida ─ Crear cuenta gratis → Registro → Continuar → Codigo → Verificar y entrar → Main
           └ Ya tengo cuenta ────→ Pin ─ (4 dígitos → "Entrar" | Face ID) → Main

Main (Inicio) ─ avatar → Perfil          ─ búsqueda → Asistente        ─ campana → Notificaciones
              ─ Añadir → Anadir          ─ Enviar → Enviar             ─ Cambiar → Cambio
              ─ Préstamos → Prestamos    ─ chip USD / "Ver todo" → Cuenta
              ─ cada movimiento → Movimiento
Barra inferior (Main, Analisis, Tarjeta, Cuenta, Cobrar, Inversiones, Perfil, Prestamos, MiPrestamo):
   Inicio→Main · Análisis→Analisis · Pagos→Enviar · Tarjetas→Tarjeta · Perfil→Perfil

Analisis ─ tarjeta de meta → Meta ─ "Inversiones" → Inversiones     (Meta: Volver → Analisis; "Añadir a la meta" → Anadir)
Enviar ─ "Cobrar" → Cobrar ;  "Enviar $150 a Lucía" → EnvioOk → "Volver al inicio" → Main
Cuenta ─ Añadir → Anadir · Enviar → Enviar · Cambiar → Cambio · movimiento → Movimiento (Volver ← Cuenta)
Anadir ─ "Añadir $500 con QR" → Cuenta        Cambio ─ "Cambiar 500 USD" → Cuenta
Notificaciones ─ filas → Cuenta / Movimiento / Meta / Cambio / Analisis
Perfil ─ Préstamos y créditos → Prestamos · Ajustes → Ajustes · Ayuda → Asistente · Cerrar sesión → Pin
Ajustes ─ Cambiar PIN → Pin · Dispositivos conectados → Notificaciones (Volver → Perfil)
Prestamos ─ "Simular mi préstamo" / Adelanto de sueldo / Línea de crédito → PrestamoSim
          ─ Préstamo activo → MiPrestamo ; Compras en cuotas → Tarjeta
PrestamoSim → Continuar → PrestamoRevisar → "Firmar con Face ID" → PrestamoOk
PrestamoOk ─ "Ver plan de cuotas" → MiPrestamo ; "Volver al inicio" → Main
```

Los destinos `href="#"` no tienen destino (**PENDIENTE**). Son: "términos" y "política de privacidad" (Registro), "¿Olvidaste tu PIN?" (Pin), "Extracto" (Cuenta), "Reportar un problema" (Movimiento), "Datos personales" y "Extractos y certificados" (Perfil), Idioma, Moneda principal y Tema (Ajustes), y "contrato" y "hoja de resumen" (PrestamoRevisar).

## 3. Detalle por pantalla

Convenciones: **ES** = estado local que sí existe en el prototipo. "Estático" = el prototipo solo lo muestra y no hace nada. Los botones sin acción están marcados "sin acción" y es **PENDIENTE** definir su comportamiento. Los textos están copiados literalmente. Los importes y las fechas son datos de ejemplo (ver sección 5).

### 3.1 Bienvenida
- Fondo decorativo: anillo grande (borde 48 `#1F2A12`) y círculo violeta `#8B7CFF` de 140.
- Marca "PrimerPaso" (en el original, "nova" en minúscula; Space Grotesk 700 26, `#C8F560`). **Revisar el ancho:** el texto es más largo que el original.
- Título: "Tu dinero,<br>más inteligente." (SG 600 44, interlineado 1.02, spacing −1.5).
- Texto: "Cuentas en varias monedas, envíos sin comisión y un asistente que te ayuda a ahorrar."
- Chips (solo informativos): "Sin comisiones" (ícono check) y "Fondos protegidos" (ícono escudo).
- Botones: **"Crear cuenta gratis"** (primario) → Registro. **"Ya tengo cuenta"** (secundario) → Pin.
- Carga, error y validación: no hay.

### 3.2 Registro (Crear cuenta)
- Botón Volver → Bienvenida. Título "Crear cuenta". Barra de pasos con 3 segmentos (1.º lleno) y texto "Paso 1 de 3".
- Texto: "Tarda menos de 3 minutos. Solo necesitas tu carnet de identidad."
- Campos (alto 52, radio 16, borde `#2A2F3A`, fondo `#13161D`):
  - "Nombre completo" (valor de ejemplo "Ana Morales");
  - "Correo electrónico" (placeholder `tu@correo.com`);
  - "Teléfono": prefijo fijo **+591** más campo con placeholder `7XX XXXXX`.
- Casilla (marcada de inicio): "Acepto los términos y la política de privacidad."
- Botón **"Continuar"** → Codigo (navega directo, sin validar).
- **PENDIENTE:** validaciones (formato del correo y del teléfono, casilla obligatoria), mensajes de error y estado de carga del envío.

### 3.3 Codigo (Verificación)
- Volver → Registro. "Paso 2 de 3" (2 segmentos llenos).
- "Revisa tu teléfono" / "Enviamos un código de 6 dígitos a tu número terminado en 482."
- 6 casillas de 48×60 (radio 14, `maxlength=1`). Ejemplo: `4 8 2 1 _ _`; la 5.ª tiene foco (borde 2 `#C8F560`).
- "¿No llegó? Reenviar en **0:42**" (estático, sin temporizador ni acción).
- "Luego, verifica tu identidad" con dos tarjetas informativas: "Foto de tu carnet — Ambos lados, con buena luz" y "Selfie en video — 3 segundos, sin lentes oscuros".
- Botón **"Verificar y entrar"** → Main.
- **PENDIENTE:** validación del código, error de código inválido o vencido, reenvío, cuenta atrás real y el flujo de captura del carnet y la selfie. "Paso 3 de 3" no tiene pantalla.

### 3.4 Pin (Desbloqueo con PIN)
- Avatar "AM" (72, violeta). "Hola de nuevo, Ana". "Ingresa tu PIN de 4 dígitos".
- 4 puntos (16 px, borde 2 `#C8F560`; el punto se rellena al teclear).
- Teclado numérico 3×4 (botones de 64 con radio 32, SG 500 26). Cada número suma un dígito (máx. 4). El botón Borrar quita uno.
- **ES:** `n` (0–4). Con `n = 4` aparece la píldora **"Entrar ›"** → Main.
- Botón de Face ID → Main directo. Enlace "¿Olvidaste tu PIN?" (sin destino).
- **PENDIENTE:** el prototipo no guarda los dígitos ni los compara con un PIN. Tampoco hay PIN incorrecto, bloqueo por intentos ni carga. Si "Cambiar PIN" (Ajustes) reutiliza esta pantalla, falta diseñar ese modo.

### 3.5 Main (Inicio)
- Cabecera: avatar "AM" (→ Perfil), buscador "Buscar o preguntar a PrimerPaso" (→ Asistente, no es un campo de texto) y campana (→ Notificaciones).
- "Patrimonio total" **$12.480**<span>,50</span> (SG 600 44; los decimales en 28 gris). Píldora "▲ 2,4% este mes" y "3 cuentas · 2 metas".
- Filtros: "Todo" (activo, fondo claro), "USD" (→ Cuenta), "EUR", "BOB" (sin acción).
- Acciones rápidas (52×52, radio 18): **Añadir** (color acento) → Anadir · **Enviar** → Enviar · **Cambiar** → Cambio · **Préstamos** → Prestamos.
- Tarjeta violeta del asistente: "Gastaste **18% menos** en restaurantes. ¿Movemos **$120** a tu meta “Viaje a Japón”?" Botones "Mover $120" y "Ahora no" (sin acción).
- "Movimientos" con enlace "Ver todo" → Cuenta. Tres filas (→ Movimiento):
  - S · Supermercado Fidalga · "Hoy · Comida" · −$42,80
  - N · Nómina · "Ayer · Ingreso" · +$2.350,00 (verde)
  - L · Lucía Rojas · "Ayer · Cena dividida" · +$18,50 (verde)
- Barra inferior de 5 pestañas (activa: Inicio).
- La propiedad editable `accent` admite `#C8F560` (por defecto), `#7CF5D3` o `#FFB86B`. Afecta al botón Añadir y a las barras de progreso de algunas pantallas.
- **PENDIENTE:** el filtro de moneda no cambia nada. "Mover $120" y "Ahora no" no tienen acción. No hay estados de carga, vacío ni error.

### 3.6 Analisis (Análisis y metas)
- "Análisis" + botón "Diciembre ⌄" (selector de mes, sin acción).
- Tarjeta: "Gastado este mes" **$1.842** · "de $2.400" · barra al 77% · "Te quedan **$558** para 11 días · vas bien".
- "Presupuestos" (barras de 8 px; color por categoría):
  - Comida y súper $520 / $600 → 87%, `#FFB86B`
  - Restaurantes $210 / $350 → 60%, `#C8F560`
  - Transporte $96 / $200 → 48%, `#7CF5D3`
  - Ocio $180 / $250 → 72%, `#8B7CFF`
- Aviso violeta: "Detectamos **3 suscripciones** que no usas hace 60 días: **$38/mes**." con botón "Revisar" (sin acción).
- "Metas" con enlace "Inversiones" → Inversiones. Dos tarjetas (→ Meta):
  - "Viaje a Japón" $2.150, 54%, "meta $4.000", barra violeta
  - "Fondo de emergencia" $3.600, 80%, "meta $4.500", barra acento
- Barra inferior (activa: Análisis).
- **PENDIENTE:** el prototipo no define umbrales para el color de las barras (naranja al 87%, verde al 60%). Las dos tarjetas de meta abren la misma pantalla Meta, que solo muestra "Viaje a Japón".

### 3.7 Enviar (Enviar dinero)
- Volver → Main. Título "Enviar dinero". Botón "Cobrar" → Cobrar.
- Fila de contactos (avatar 52 con iniciales): Lucía (LR, seleccionada, con anillo), Mateo (MV), Camila (CA), Jorge (JP) y "Nuevo" (+). **Sin acción de selección** (sin ES).
- Aviso: "Titular verificado: **Lucía Rojas** · cuenta en Banco Unión, termina 4821".
- "Tú envías" **$150** (SG 600 64) y botón "USD · saldo $8.210".
- Tarjeta de resumen: "Lucía recibe" **Bs 1.036,50** · "Tipo de cambio" 1 USD = 6,91 BOB · "Comisión" **$0,00** (verde) · "Llega" En segundos.
- Campo "Concepto" (valor "Cena del viernes"). Chips: "Dividir entre 4", "Programar", "Repetir mensual" (sin acción).
- Botón **"Enviar $150 a Lucía"** → EnvioOk.
- **PENDIENTE:** no hay teclado ni campo para escribir el importe. Tampoco hay validaciones (saldo insuficiente, límites, titular), confirmación con PIN o Face ID, estado de carga ni error de envío.

### 3.8 EnvioOk (Envío completado)
- Círculo de éxito (112/76, ícono check). "¡Enviado!" (SG 600 32). "Lucía recibió **Bs 1.036,50** en 3 segundos."
- Tabla: Para "Lucía Rojas" · Enviaste "$150,00" · Comisión "$0,00" · Concepto "Cena del viernes" · Referencia "NV-82K4-19QF".
- Botones: "Compartir comprobante" (sin acción) y **"Volver al inicio"** → Main.

### 3.9 Tarjeta (Tarjetas y seguridad)
- "Tarjetas" y botón "+" (aria "Añadir tarjeta", sin acción).
- Tarjeta física (206 alto, radio 24, color acento): "PrimerPaso" (en el original, "nova", 22 px), etiqueta "Física · Metal", "•••• 4821", "Ana Morales · vence 09/30".
- 3 botones (64 alto): "Congelar", "Ver datos" y "Virtual 1 uso" (violeta). Sin acción.
- "Seguridad": 4 interruptores (**ES**: `online`, `atm`, `contactless`, `travel`; inicial: sí, no, sí, sí):
  - Compras online — "Pide confirmación en compras de más de $200"
  - Retiros en cajero — "Desactivado: actívalo solo cuando lo necesites"
  - Pago sin contacto — "Con el móvil y la tarjeta física"
  - Modo viaje — "Bloquea pagos fuera del país donde estás"
- "Límite mensual" **$1.500** con barra al 42%.
- Barra inferior (activa: Tarjetas).
- **PENDIENTE:** el texto de "Retiros en cajero" dice "Desactivado" aunque el estado cambia. Definir si el texto es fijo o varía. Falta además el diseño de "Congelar", "Ver datos" y "Virtual 1 uso", y la tarjeta es una sola (sin carrusel).

### 3.10 Cuenta (Cuenta en dólares)
- Volver → Main. "Dólares" con chip "USD".
- "Saldo disponible" **$8.210**<span>,00</span> (SG 600 48). Botón "Cuenta 1029 4821 77" con ícono (copiar, sin acción).
- Acciones: Añadir → Anadir · Enviar → Enviar · Cambiar → Cambio · Extracto (sin destino).
- "Movimientos" con botón "Filtrar" (sin acción). Grupos:
  - HOY: Supermercado Fidalga ("Comida · Tarjeta 4821", −$42,80) · Uber ("Transporte", −$6,40)
  - AYER: Nómina — Tech Andina ("Ingreso", +$2.350,00) · Lucía Rojas ("Cena dividida", +$18,50) · Café Typica ("Restaurantes", −$4,90)
- Cada fila → Movimiento. Barra inferior (activa: Inicio).

### 3.11 Movimiento (Detalle)
- Volver → Cuenta. Título "Detalle". Letra "S", "Supermercado Fidalga", **−$42,80**, etiqueta verde "Completado".
- Tabla: Fecha "Hoy, 13:24" · Categoría (botón "Comida y súper ⌄", sin acción) · Tarjeta "Física •••• 4821" · Lugar "Av. Arce, La Paz" · "Bs cobrados" "Bs 295,75 · 1 USD = 6,91".
- Botones "Dividir gasto" y "Adjuntar recibo" (sin acción).
- Aviso violeta: "Es tu 4.ª compra aquí este mes. Llevas **$168** en Fidalga."
- Enlace rojo `#FF8A80` "Reportar un problema" (sin destino).
- Todas las filas de Inicio, Cuenta y Notificaciones abren esta misma pantalla con los mismos datos. **PENDIENTE:** el diseño para ingresos (por ejemplo, la nómina) y los otros tipos de movimiento.

### 3.12 Anadir (Añadir dinero)
- Volver → Main. "Monto" **$500** (SG 600 60) y chips "+$50", "+$100", "+$500" (sin acción).
- "¿Cómo quieres añadirlo?": tarjetas de selección con radio (el prototipo las dibuja estáticas, sin ES):
  - Transferencia bancaria — "Gratis · llega en 1 día hábil"
  - **QR Simple** (seleccionada, borde `#C8F560`) — "Gratis · al instante"
  - Tarjeta de débito — "0,5% · al instante"
  - Efectivo en agentes — "Gratis · en 2.000 puntos del país"
- Botón **"Añadir $500 con QR"** → Cuenta.
- **PENDIENTE:** el selector, el monto editable y el texto del botón dinámico no están implementados. Tampoco hay validaciones, carga o error. El monto sale de los chips (aunque no suman).

### 3.13 Cambio (Cambiar divisas)
- Volver → Main. Dos tarjetas: "Desde · saldo $8.210" **−500,00** botón "USD ⌄"; "A · saldo €2.940" **+460,20** (acento) botón "EUR ⌄". Botón circular de intercambio (aria "Invertir monedas", sin acción).
- "1 USD = **0,9204 EUR**" y "Tasa fija 0:28" (verde, estático).
- Tarjeta "Últimos 30 días" "+0,36%" con gráfico de línea (polyline acento, 330×64).
- Interruptor **ES** `auto` (inicial: no): "Cambio automático" — "Cambia solo cuando 1 USD llegue a 0,93 EUR".
- Botón **"Cambiar 500 USD"** → Cuenta y texto "Sin comisión hasta $1.000 al mes".
- **PENDIENTE:** no se puede editar el importe y la conversión no se calcula (460,20 es fijo, aunque 500×0,9204 = 460,20). La cuenta atrás de la tasa fija ("0:28") no corre. No hay selector de moneda, ni carga, ni error por tasa vencida.

### 3.14 Cobrar (Cobrar con QR)
- Volver → Main. Tarjeta clara `#F2F4F7` (radio 28) con QR, "Ana Morales" y "nova.me/anamorales" (**PENDIENTE:** dominio real).
- Botones "Monto", "Copiar" y "Compartir" (sin acción).
- "Solicitudes pendientes": "Mateo te debe $25,00" ("Entradas del cine · hace 2 días") y "Camila te debe $12,00" ("Taxi al aeropuerto · ayer"); cada una con botón "Recordar" (sin acción).
- Barra inferior.
- **PENDIENTE:** el QR del prototipo es un dibujo decorativo (no se puede escanear). Hay que generar uno real con el enlace de cobro.

### 3.15 Meta (Viaje a Japón)
- Volver → Analisis. Anillo de progreso 200×200 (pista `#232834`, trazo violeta 16, `dasharray 271.4 502.7`, 54%) con "$2.150" y "de $4.000 · 54%".
- Aviso violeta: "A este ritmo llegas en **agosto 2027**, dos meses antes de tu viaje."
- "Ahorro automático": 3 interruptores (**ES**: `round` sí, `weekly` sí, `salary` no):
  - Redondeo de compras — "Cada compra se redondea al dólar siguiente"
  - $50 cada lunes — "Desde tu cuenta en dólares"
  - 10% de cada nómina — "Se aparta apenas llega tu sueldo"
- Botones: **"Añadir a la meta"** → Anadir y "Retirar" (sin acción).

### 3.16 Inversiones
- "Inversiones" y botón "+" (acento, aria "Invertir", sin acción).
- "Valor de tu cartera" **$1.240,30** · "▲ $79,40 (6,8%) en el año". Gráfico de línea (332×90).
- Rangos "1S", "1M", "6M", **"1A"** (activo), "Todo" (sin ES, es solo visual).
- "Tus activos": ETF S&P 500 ($620,10, +9,1%) · Bonos del Tesoro ("Renta fija · 4,6% anual", $400,00, +2,3%) · Oro ($145,20, +5,8%) · Bitcoin ("Cripto · alto riesgo", $75,00, **−3,4%** en `#FF8A80`).
- Aviso legal: "Invertir conlleva riesgo: el valor puede subir o bajar. Rentabilidades pasadas no garantizan resultados futuros."
- Barra inferior.
- **PENDIENTE:** que el rango cambie los datos del gráfico, y el detalle de cada activo.

### 3.17 Asistente (PrimerPaso)
- Volver → Main. Título "PrimerPaso" con etiqueta "Asistente".
- Conversación de ejemplo (estática):
  - Usuario: "¿Cuánto gasté en Uber este mes?"
  - PrimerPaso: "Llevas **$58,30** en 11 viajes, un 22% más que en noviembre. La mayoría fueron de noche, entre Sopocachi y Calacoto." + 4 barras (Sep · Oct · Nov · Dic).
  - Usuario: "Ponme un límite de $40 para enero"
  - PrimerPaso: "Listo. Te aviso al llegar a $30 y a $40. ¿Lo aplico también a otras apps de transporte?" con botones "Sí, a todas" y "Solo Uber".
- Sugerencias: "¿Puedo pagar el viaje?" y "Resumen del mes".
- Campo "Pregúntale a PrimerPaso…" (aria "Mensaje para PrimerPaso") y botón de voz (aria "Hablar").
- **PENDIENTE:** todo el comportamiento (envío, respuestas, estado "escribiendo", errores, voz). Falta definir el servicio del asistente.

### 3.18 Notificaciones
- Volver → Main. "Notificaciones" y botón "Leer todo" (sin acción).
- HOY:
  - Alerta de seguridad (fondo `#2A1616`): "Nuevo inicio de sesión" / "iPhone 15 en Santa Cruz, hoy 09:12. ¿Fuiste tú?" con botones "Fui yo" y "No fui yo, bloquear" (sin acción).
  - "Recibiste $18,50 de Lucía" ("Cena dividida · 10:40") → Cuenta
  - "Pago con tarjeta: $42,80" ("Supermercado Fidalga · 13:24") → Movimiento
- AYER:
  - "Tu meta “Viaje a Japón” pasó el 50%" ("Vas dos meses adelantada") → Meta
  - "El euro llegó a tu tasa objetivo" ("1 USD = 0,92 EUR · Toca para cambiar") → Cambio
  - "Tu resumen semanal está listo" ("Gastaste $214, un 9% menos") → Analisis
- **PENDIENTE:** estado de leído y no leído, y el estado vacío.

### 3.19 Perfil
- Avatar "AM" (84), "Ana Morales", "@anamorales · cliente desde 2025", etiqueta "Plan PrimerPaso Plus".
- Tarjeta acento: "Invita y ganen $10 cada uno" / "Cuando tu amigo haga su primer pago", botón "Invitar" (sin acción).
- Lista: Datos personales ("Nombre, dirección, documentos", sin destino) · Préstamos y créditos ("Tu préstamo, cuotas y ofertas") → Prestamos · Extractos y certificados ("Descarga en PDF cuando quieras", sin destino) · Ajustes ("Idioma, moneda, notificaciones") → Ajustes · Ayuda ("Chat 24/7 con personas reales") → Asistente.
- "Cerrar sesión" (rojo) → Pin. Barra inferior.
- **PENDIENTE:** "Ayuda" promete "personas reales" pero enlaza al asistente. Confirmar si es un chat de soporte aparte.

### 3.20 Ajustes
- Volver → Perfil. "Seguridad": 4 interruptores (**ES** `face` sí, `hide` no, `push` sí, `lock2` sí):
  - Face ID — "Para entrar y confirmar pagos"
  - Ocultar saldos — "Muestra •••• hasta que toques"
  - Notificaciones — "Pagos, alertas y consejos"
  - Bloqueo al salir — "Pide PIN al volver a la app"
- Filas: Cambiar PIN ("Último cambio hace 3 meses") → Pin · Dispositivos conectados ("2 dispositivos") → Notificaciones.
- "Preferencias": Idioma "Español", Moneda principal "USD", Tema "Oscuro" (sin destino).
- **PENDIENTE:** el prototipo solo tiene tema oscuro. Pantallas de idioma, moneda y tema. Pantalla propia de dispositivos conectados.

### 3.21 Prestamos (Préstamos y créditos)
- Volver → Main. Tarjeta acento: "Preaprobado para ti" / "Hasta $10.000" / "Respuesta en 1 minuto, sin papeleo ni garante. Tasa fija desde 14,5% anual." con botón **"Simular mi préstamo"** → PrestamoSim.
- "Tu préstamo activo" (→ MiPrestamo): "Préstamo personal · $3.000", "7 de 18 cuotas", barra al 39%, "Próxima: **$186,45** el 5 de enero", "Ver plan".
- "Otras opciones": Adelanto de sueldo ("Hasta 50% de tu nómina · sin intereses, $2 fijo") → PrestamoSim · Compras en cuotas ("Divide compras de más de $100 en 3, 6 o 12 meses") → Tarjeta · Línea de crédito ("Usa solo lo que necesites y paga solo por eso") → PrestamoSim.
- Aviso: "Si adelantas la cuota de enero hoy, ahorras **$4,20** en intereses."
- **PENDIENTE:** los tres productos "Otras opciones" no tienen flujo propio. Los dos primeros comparten el simulador de préstamo personal, que no sirve para ellos.

### 3.22 PrestamoSim (Simulador)
- Volver → Prestamos. "Simula tu préstamo". "¿Cuánto necesitas?" con importe en SG 600 52.
- Selector de monto (5 botones): $1.000 · $2.500 · **$5.000** · $8.000 · $10.000 (inicial: índice 2).
- "¿En cuántos meses?": 6 m · 12 m · **24 m** · 36 m (inicial: índice 2).
- **ES:** `a` (monto) y `t` (plazo). Los botones activos tienen fondo `#F2F4F7` y texto `#0B0D12`, con `aria-pressed`.
- **Cálculo real** (cuota francesa): `r = 0,145 / 12`, `cuota = P·r / (1 − (1+r)^−n)`, `intereses = cuota·n − P`, `total = cuota·n`. Formato: "$" más miles con "." y decimales con ",".
- Tarjeta: "Cuota mensual" (acento), "Tasa anual fija" 14,5%, "Intereses totales", "Total a pagar", "Primera cuota" "5 de febrero" (fijo).
- "Paga antes cuando quieras, sin penalidad." Botón **"Continuar"** → PrestamoRevisar. Nota: "Simulación referencial. La tasa final depende de tu evaluación."
- **PENDIENTE:** la selección **no se transmite** a la pantalla siguiente (ver 3.23). Tampoco hay errores ni carga.

### 3.23 PrestamoRevisar (Revisa y firma)
- Volver → PrestamoSim. Tabla: Recibes **$5.000,00** · Plazo 24 meses · Cuota mensual **$241,25** (acento) · Tasa anual fija 14,5% · Costo financiero total 15,9% anual · Seguro de desgravamen Incluido · Total a pagar $5.789,93.
- "Depositamos en" → fila "Cuenta en dólares" / "1029 4821 77".
- "¿Para qué lo usarás?": chips Viaje (seleccionado), Estudios, Hogar, Deudas, Otro (sin ES).
- Casilla marcada: "Leí y acepto el contrato y la hoja de resumen."
- Botón **"Firmar con Face ID"** → PrestamoOk.
- **PENDIENTE:** estos valores son fijos (corresponden a $5.000 y 24 meses). Hace falta recibirlos de la pantalla anterior. De la tabla, la cuota $241,25 se acerca al cálculo del simulador, pero el **total ($5.789,93) y el CFT 15,9%** no están derivados en el código: definir su fórmula o traerlos del servicio. Tampoco hay autenticación con Face ID, ni carga, ni error de firma.

### 3.24 PrestamoOk (Préstamo aprobado)
- Círculo de éxito. "¡Préstamo aprobado!" (SG 600 30). "**$5.000** ya están en tu cuenta en dólares."
- Tabla: Cuota mensual $241,25 · Primera cuota "5 de febrero de 2027" · Última cuota "5 de enero de 2029" · Débito automático "Activado" (acento).
- Aviso: "Te aviso 3 días antes de cada cuota y si tu saldo no alcanza."
- Botones "Ver plan de cuotas" → MiPrestamo y **"Volver al inicio"** → Main.

### 3.25 MiPrestamo (Préstamo personal)
- Volver → Prestamos. "Te falta pagar" **$1.909,72** · "de $3.000 · 11 cuotas restantes · 14,5% fija". Barra al 39%.
- Botones "Pagar cuota" (acento) y "Adelantar pago" (sin acción).
- Interruptor **ES** `auto` (inicial: sí): "Débito automático" — "Cada día 5 desde tu cuenta en dólares".
- "Cuotas": 5 ene 2027 ("Cuota 8 · próxima", $186,45, ícono acento) · 5 feb 2027 ("Cuota 9", $186,45) · 5 dic 2026 ("Cuota 7 · pagada") · 5 nov 2026 ("Cuota 6 · pagada").
- Aviso: "Si lo pagas todo hoy ahorras **$141,23** en intereses. Sin penalidad."
- **Incoherencias de los datos de ejemplo (PENDIENTE de aclarar):** (a) la lista de cuotas pone la 9.ª (feb) antes de las pagadas, así que el orden no es cronológico; (b) "11 cuotas restantes" × $186,45 = $2.050,95, que no coincide con "$1.909,72"; (c) en Préstamos figura "7 de 18 cuotas", mientras aquí la cuota 7 está pagada y la 8 es la próxima. Confirmar si 7 es el número de cuotas pagadas.

## 4. Sistema visual

Fuente: CSS en línea del prototipo. No hay tokens nombrados. Los nombres de abajo son propuestos.

### 4.1 Colores
| Token propuesto | Valor | Uso |
|---|---|---|
| `bg` | `#0B0D12` | Fondo de pantalla |
| `surfaceNav` | `#0F1218` | Barra inferior (borde superior `#1C2029`) |
| `surface` | `#13161D` | Tarjetas, campos |
| `surfaceAlt` | `#171A22` | Botones secundarios, íconos |
| `track` | `#232834` | Pistas de barras, segmentos inactivos |
| `border` | `#2A2F3A` | Bordes de campos e interruptores apagados |
| `divider` | `#1C2029` | Líneas de lista |
| `text` | `#F2F4F7` | Texto principal |
| `textMuted` | `#9AA3B2` | Texto secundario |
| `accent` | `#C8F560` | Acción principal, positivos (alternativas del prototipo: `#7CF5D3`, `#FFB86B`) |
| `accentSoft` | `#1F2A12` | Fondo de éxito y etiquetas de acento |
| `accentOnDark` | `#E2FF9E` | Hover de enlaces |
| `accentMutedText` | `#2E3A10` | Texto secundario sobre tarjeta acento |
| `violet` | `#8B7CFF` | Avatar, asistente, metas |
| `violetSoft` | `#1A1730` | Fondo de avisos del asistente |
| `violetText` | `#C9C2FF` | Texto sobre `violetSoft` |
| `danger` | `#FF8A80` | Negativos, cerrar sesión, alerta |
| `dangerSoft` | `#2A1616` | Fondo de alerta de seguridad |
| `dangerText` | `#E3C2BF` | Texto sobre `dangerSoft` |
| `orange` | `#FFB86B` | Categoría "Comida" (87%) y avatar |
| `mint` | `#7CF5D3` | Categoría "Transporte", avatar |
| `qrCard` / `qrText` | `#F2F4F7` / `#4A5262` | Tarjeta de QR (texto secundario) |

### 4.2 Tipografía
- **Space Grotesk** (500, 600, 700): títulos, importes y marca. **Inter** (400, 500, 600): resto. Respaldo: `system-ui, sans-serif`.
- Tamaños (px): 11 (nota legal, barra inferior) · 12 (secundarios) · 13 (etiquetas, chips) · 14 (filas) · 15 (campos) · 16 (botones, párrafos) · 18 (secciones h2) · 20 · 22 (título de pantalla con volver) · 24 · 26 (título de pestaña, marca) · 30-34 (éxito, oferta) · 40-48 (importes) · 52-64 (importe principal) · 44 (título de bienvenida).
- Letter-spacing: −0,5 a −2 en importes grandes. Interlineado: 1,4 a 1,5 en párrafos y 1,02-1,05 en títulos grandes.

### 4.3 Tamaños y espaciados
- Lienzo 390×844. Padding de pantalla: 20 a los lados, 20 arriba. Barra de cabecera: 44 de alto, gap 12.
- Botón primario: alto 56, radio 28, ancho completo, SG/Inter 600 16. Posición: `bottom: 28` (20 en Cambio, Meta y PrestamoSim; 24 en Asistente); apilados con gap 10.
- Botones pequeños y chips: alto 36 (variantes de 32, 34, 28, 40, 48, 52), radio 18, padding horizontal 14 y texto 13.
- Botón redondo de volver: 44×44, radio 22, fondo `surfaceAlt`.
- Campos: alto 52 y radio 16 (Concepto: 44 y radio 14). Casillas OTP: 48×60 y radio 14.
- Tarjetas: radio 22 (también 18, 20, 24 y 28), padding 14 a 18. Tarjeta bancaria: alto 206.
- Íconos en tarjeta: 40×40 y radio 14 (36 y radio 12 en variante pequeña). Acciones rápidas: 52×52 y radio 18.
- Filas de lista: alto mínimo 52 a 60, separador de 1.
- Interruptor: 48×28, bola 22, radio 14. Barras de progreso: alto 6, 8 o 10.
- Barra inferior: alto 84, 5 columnas, padding `10 8 0`, texto 11, ícono 22.
- Íconos SVG: 14 a 26 px, trazo 2.
- Espacios habituales entre bloques: 8, 10, 12, 14, 16, 18, 20, 22.

## 5. Datos: ejemplo frente a servicio real

El prototipo **no llama a ningún servicio**. Todos los datos son de ejemplo, escritos en el código. La tabla indica cuáles tienen que venir de un servicio real. **PENDIENTE:** no se definió el backend, así que las rutas y los contratos están sin decidir.

### 5.1 Debe venir de un servicio real
| Dato | Pantallas |
|---|---|
| Sesión, registro, OTP, PIN, biometría | Registro, Codigo, Pin, Ajustes |
| Perfil (nombre, usuario, plan, antigüedad) | Perfil, Pin, Registro |
| Cuentas y saldos (USD, EUR, BOB), patrimonio | Main, Cuenta, Enviar, Cambio |
| Movimientos y detalle | Main, Cuenta, Movimiento |
| Contactos, titular verificado, envío | Enviar, EnvioOk |
| Tasa de cambio y conversión | Cambio, Enviar |
| Solicitudes de cobro y enlace/QR | Cobrar |
| Tarjetas, límites, interruptores de seguridad | Tarjeta |
| Presupuestos, gasto del mes, metas | Analisis, Meta |
| Cartera y activos | Inversiones |
| Asistente (conversación) | Asistente, Main (sugerencia) |
| Notificaciones y dispositivos | Notificaciones, Ajustes |
| Préstamos: oferta preaprobada, activo, plan de cuotas, firma | Prestamos, MiPrestamo, PrestamoRevisar, PrestamoOk |
| Ajustes de preferencias | Ajustes |

### 5.2 Lógica que sí está en el prototipo (se replica en el cliente)
- Teclado del PIN (hasta 4 dígitos, borrar).
- Interruptores (estado local, en Tarjeta, Cambio, Meta, Ajustes y MiPrestamo).
- Simulador de préstamo: cuota francesa al 14,5% anual (sección 3.22). La tasa final "depende de tu evaluación", así que el servicio debería poder devolver otra.

### 5.3 Texto fijo de la interfaz
Todos los títulos, etiquetas y avisos legales. Los textos de ejemplo del asistente (Main, Analisis, Movimiento y Prestamos) son dinámicos en producto.

### 5.4 Recursos gráficos a reproducir
- Gráfico de tasa (Cambio): `viewBox 0 0 330 64`, polyline acento, trazo 2,5, 12 puntos.
- Gráfico de cartera (Inversiones): `viewBox 0 0 332 90`, polyline acento, trazo 2,5, 20 puntos.
- Anillo (Meta): círculo r 80, trazo 16, pista `#232834`, progreso violeta, inicio arriba (rotar −90°).
- QR (Cobrar): dibujo estático. Reemplazar por un QR generado.
- Los puntos exactos de las polilíneas están en [Cambio.dc.html](fuente/project/Cambio.dc.html) e [Inversiones.dc.html](fuente/project/Inversiones.dc.html).

## 6. Propuesta de organización en Flutter (MVVM)

Estado actual del repositorio: `pubspec.yaml` (`primerpaso_mobile`, Dart ^3.14) y un `lib/main.dart`. **PENDIENTE de decisión:** gestor de estado y navegación. Propuesta: `ChangeNotifier` + `provider` para los ViewModels y `go_router` para navegar.

```
lib/
  main.dart · app.dart
  core/
    theme/        colores, tipografía, medidas (sección 4)
    widgets/      botón primario, chip, tarjeta, fila de lista, interruptor,
                  barra de progreso, barra inferior, cabecera con volver, íconos
    routing/      rutas
    format/       moneda y fechas (formato "1.234,50")
    network/      cliente HTTP (PENDIENTE: definir backend)
  features/<módulo>/
    model/        entidades
    data/         repositorio (interfaz) + implementación de ejemplo (Fake) + real (PENDIENTE)
    viewmodel/    estado y acciones
    view/         pantallas (sin lógica de negocio)
```

| Módulo | Vistas | ViewModel | Modelo |
|---|---|---|---|
| `auth` | Bienvenida, Registro, Codigo, Pin | `RegistroVM`, `CodigoVM`, `PinVM` (dígitos, desbloqueo) | `Sesion`, `Usuario` |
| `home` | Main, barra inferior | `HomeVM` | `Patrimonio` |
| `accounts` | Cuenta, Movimiento, Anadir, Cambio | `CuentaVM`, `MovimientoVM`, `AnadirVM`, `CambioVM` | `Cuenta`, `Movimiento`, `MetodoDeposito`, `TasaCambio` |
| `payments` | Enviar, EnvioOk, Cobrar | `EnviarVM`, `CobrarVM` | `Contacto`, `Envio`, `SolicitudCobro` |
| `cards` | Tarjeta | `TarjetaVM` (interruptores, límite) | `Tarjeta`, `OpcionSeguridad` |
| `insights` | Analisis, Meta, Inversiones | `AnalisisVM`, `MetaVM`, `InversionesVM` | `Presupuesto`, `Meta`, `Activo` |
| `assistant` | Asistente | `AsistenteVM` | `MensajeChat` |
| `notifications` | Notificaciones | `NotificacionesVM` | `Notificacion` |
| `profile` | Perfil, Ajustes | `PerfilVM`, `AjustesVM` | `Preferencias` |
| `loans` | Prestamos, PrestamoSim, PrestamoRevisar, PrestamoOk, MiPrestamo | `PrestamosVM`, `SimuladorVM` (fórmula 3.22), `PrestamoVM` | `OfertaPrestamo`, `Prestamo`, `Cuota` |

Reglas: la vista solo lee el ViewModel y llama sus métodos. El ViewModel usa repositorios (interfaces). Al inicio todos los repositorios son `Fake` con los datos de ejemplo del prototipo, y se cambian por el servicio real cuando exista. Los estados de carga, error y vacío se añaden en los ViewModels (**PENDIENTE de diseño**, el prototipo no los muestra).

## 7. Plan de implementación con commits

Conventional Commits, en español, formato `tipo(módulo): acción`. Sin firmas ni menciones a asistentes.

| # | Paso | Commit |
|---|---|---|
| 1 | Tema y tokens (secc. 4) | `feat(core): agrega tema, colores y tipografía` |
| 2 | Widgets compartidos | `feat(core): agrega componentes visuales compartidos` |
| 3 | Rutas y barra inferior | `feat(core): configura rutas y barra de navegación` |
| 4 | Formato de moneda y fechas | `feat(core): agrega formato de moneda y fechas` |
| 5 | Acceso: Bienvenida, Registro, Código | `feat(auth): agrega bienvenida, registro y verificación` |
| 6 | PIN | `feat(auth): agrega desbloqueo con PIN` |
| 7 | Inicio | `feat(home): agrega pantalla de inicio` |
| 8 | Cuenta y movimientos | `feat(accounts): agrega cuenta y detalle de movimiento` |
| 9 | Añadir y cambiar | `feat(accounts): agrega añadir dinero y cambio de divisas` |
| 10 | Enviar y cobrar | `feat(payments): agrega envío, comprobante y cobro con QR` |
| 11 | Tarjetas | `feat(cards): agrega tarjetas y seguridad` |
| 12 | Análisis, metas e inversiones | `feat(insights): agrega análisis, metas e inversiones` |
| 13 | Asistente | `feat(assistant): agrega pantalla del asistente` |
| 14 | Notificaciones | `feat(notifications): agrega listado de notificaciones` |
| 15 | Perfil y ajustes | `feat(profile): agrega perfil y ajustes` |
| 16 | Simulador de préstamo | `feat(loans): agrega simulador con cálculo de cuota` |
| 17 | Resto de préstamos | `feat(loans): agrega revisión, aprobación y plan de cuotas` |
| 18 | Repositorios reales (cuando exista backend) | `feat(core): conecta repositorios con el servicio` |
| 19 | Estados de carga y error | `feat(core): agrega estados de carga, error y vacío` |
| 20 | Pruebas | `test(loans): agrega pruebas del cálculo de cuota` |

Orden recomendado: 1 a 4 (base), luego 5 y 6, luego 7, y las demás pantallas en el orden de la tabla. Los pasos 18 y 19 dependen de definir el backend y el diseño de errores.

## 8. Lista de pendientes

1. Dominio del enlace de cobro, logotipo y nombre del asistente con la marca PrimerPaso; y confirmar la página `#page-dcb81aee8d83` (no existe).
2. Exportar capturas por pantalla.
3. Pantalla inicial real y regla de sesión.
4. Backend, contratos y autenticación.
5. Estados de carga, error, vacío y validaciones (casi ninguno está diseñado).
6. Botones sin acción y enlaces sin destino (secciones 2 y 3).
7. Paso 3 de 3 del registro (identidad con carnet y selfie).
8. Incoherencias de datos en MiPrestamo y Revisar (3.23 y 3.25).
9. Modo claro (el prototipo solo tiene oscuro) y tablets.
10. Verificar el paquete `material_ui: ^1.1.0` del `pubspec.yaml` (no se comprobó).
