[English](README.md) · **Español**

<p align="center"><img src="docs/images/logo.png" width="128" alt="El logo de TrailMate: una insignia redonda con un aro dorado, una huella blanca y un sendero que serpentea"></p>

<h1 align="center">TrailMate</h1>

Un entrenador de subida de nivel para **World of Warcraft: Forever** (versión 1.60 del juego, interfaz 16001). Te lleva por guías de misiones con su propia flecha y una línea de puntos en el mapa. Te dice qué aprender en el instructor de clase, qué talento coger después y qué vender, guardar o subastar en el vendedor, y te explica por qué.

<p align="center"><img src="docs/images/step-preview.png" width="615" alt="La ventana de pasos siguiendo la guía de Desolace, 26 de 90 pasos hechos: recoger Bone Collector de Bibbly F'utzbuckle, con los pasos siguientes y los botones Deshacer, Hecho y Saltar. Al lado, el modelo 3D del juego de Bibbly F'utzbuckle, con Hablar con"></p>

**Aconseja, nunca juega.** TrailMate no pulsa teclas, no mueve a tu personaje, no compra, no vende, no aprende hechizos ni gasta puntos de talento. Lee el juego y muestra texto, una flecha y marcas en el mapa; cada acción es tuya.

**No necesita ningún otro addon.** La flecha, las marcas del minimapa y del mapa del mundo, las guías y el planificador de viajes son suyos. Puedes tener otros addons instalados; TrailMate no los usa.

> **Estado: beta (0.5.3-beta).** Se juega y se prueba sobre todo con un personaje, un cazador de la Horda entre los niveles 33 y 39; las misiones de clase se comprobaron además con un chamán trol de nivel 1. Habrá cosas por pulir: mira los [problemas conocidos](#problemas-conocidos). Los avisos de fallos y las pull requests son bienvenidos, en inglés o en español ([CONTRIBUTING.es.md](CONTRIBUTING.es.md)). Sin relación con Blizzard Entertainment.

## Capturas

**En una mazmorra: cada objetivo con su cuenta, y el jefe al que matar**

<img src="docs/images/dungeon-window.png" width="615" alt="La ventana dentro de Scarlet Monastery, mazmorra 1 de 4: la misión Into The Scarlet Monastery con sus cuatro jefes, Herod ya muerto y una lupa junto a los demás. Al lado, el modelo 3D del juego de High Inquisitor Whitemane, con Matar">

| La flecha, con la distancia | En el minimapa, como los botones de otros addons |
|---|---|
| ![La flecha apuntando al siguiente paso, a 1,9 km](docs/images/arrow.png) | ![El botón de TrailMate con la huella en el borde del minimapa](docs/images/minimap-button.png) |
| **De viaje: primero la piedra de hogar** | **El botón para usarla, bajo la flecha** |
| ![La ventana de pasos en un viaje a Tuercespina: usa tu piedra de hogar y luego camina](docs/images/trip-window.png) | ![El botón de la piedra de hogar bajo el texto de la flecha](docs/images/hearthstone-button.png) |

**En vuelo: el maestro de vuelo que hay que elegir, con un aro dorado**

<img src="docs/images/flight-map.jpg" width="400" alt="El mapa de vuelos de Kalimdor del juego, con las rutas desde Orgrimmar y un aro dorado alrededor del maestro de vuelo de Shadowprey Village, en Desolace">

Las capturas son del juego en inglés; con el cliente en español, el addon habla en español.

## Qué hace hoy

| Función | Cómo |
|---|---|
| Guías de misiones | 78 guías para las dos facciones, del nivel 1 al 60, dentro del addon (`/tm guía`). Elige la de tu nivel y tu raza, y pasa a la siguiente cuando terminas. Cada paso es coger, hacer o entregar, con el sitio de quien da la misión, del objetivo o de la entrega. Las misiones opcionales van marcadas. Las fuentes de los datos están más abajo. |
| Una ruta con tu diario | Sin guía, `/tm diario` ordena tus misiones por nivel con los colores del juego, elige **una zona** y hace la ruta de la más cercana a la más lejana. Te dice qué dejar para más tarde (demasiado difícil, de grupo o élite), qué te conviene abandonar y qué zonas vienen después. |
| Elegir paso | La ventana lista los próximos pasos; pulsa uno (o `/tm elegir 3`) para hacerlo primero. Los pasos se marcan solos con lo que pasa en el juego. |
| Flecha | La flecha de TrailMate apunta al paso actual con la distancia, según hacia dónde miras, y cambia de color cuando te giras. Si un paso necesita un objeto (tu piedra de hogar o un objeto de misión), aparece un botón para usarlo junto a la flecha y en la ventana. |
| Marcas en el mapa | Un alfiler morado en el minimapa con la punta en el objetivo, para que se sigan viendo las marcas de misión del juego que hay debajo; si el objetivo está fuera del minimapa, una flechita morada en el borde. El mismo alfiler en el mapa del mundo. |
| Línea de puntos | En el mapa del mundo, puntos por el camino hasta el objetivo, como una ruta andada. TrailMate aprende los caminos que recorres (`/tm rastro`) y la flecha los sigue, así rodea muros y sube rampas en vez de atravesar una ciudad en línea recta. El addon puede traer caminos ya andados por las capitales; todavía no trae ninguno. |
| Al llegar a un sitio nuevo | Al llegar a un campamento con misiones (por ejemplo, Grom'gol), primero te lista las misiones que coger allí y te propone poner la piedra de hogar. |
| Mazmorras por nivel | `/tm mazmorra` lista las mazmorras que te van por nivel y facción, con el nivel de sus enemigos en Forever y cuántas misiones conviene coger antes de entrar. `/tm mazmorra 2` prepara un plan: primero quien da cada misión, luego la entrada (la más cercana si hay dos) y después las entregas; al terminar, vuelves a tu guía. Dentro, la ventana lista lo que queda de cada misión (sus objetivos tal como los dice el juego, con la cuenta), y una lupa junto a cada bicho que hay que matar lo enseña. |
| La mazmorra de tu grupo | Si pones un grupo en el buscador de grupo del juego, o pides entrar en uno, una barra bajo la ventana te ofrece el camino a esa mazmorra; tu guía espera hasta que la pulses. La flecha va a la entrada (en vuelo si es más rápido) y la ventana lista las misiones de la mazmorra que aún puedes coger, con dónde están: pulsa una para cogerla de camino. `/tm mazmorra ir 2` hace lo mismo con una mazmorra de la lista. |
| Vista previa del paso | Una lupa junto al paso actual: al pasar el ratón por ella (o por el paso) ves de quién trata el paso, con su modelo 3D del juego, y qué hacer: a quién hablar o entregar la misión, a quién matar o quién suelta el objeto. Los objetos (un cofre, una planta) solo enseñan su nombre. Un clic en la lupa la deja fija junto a la ventana (`/tm vista si`). |
| Misiones de clase | Las misiones de tu clase y tu raza (tótems, mascotas, formas, actitudes, monturas...) como misiones secundarias. Al subir de nivel, y al entrar en el juego, TrailMate te dice cuáles puedes coger ya, una vez cada una. `/tm clase` las lista con quién las da y dónde (una por misión, del instructor más cercano) y el siguiente nivel que trae más; `/tm clase 1` te lleva a quien la da, luego a entregarla, y vuelves a tu guía. Niveles 1 a 59. |
| Talentos | Junto a la ventana de talentos del juego: plantillas por clase (para el cazador, una build de subida 31/16/4 y una por rama). Al pasar el ratón por una plantilla, sale una miniatura de las tres ramas con el nivel al que se coge cada talento. El siguiente talento brilla en la ventana del juego, y cada talento que falta lleva una etiqueta con su nivel. |
| Recordatorios | Una barra arriba de la ventana cuando tienes las bolsas llenas (ve a vender), cuando subes de nivel (ve al instructor) y cuando tienes un punto de talento. Cada uno tiene un botón que pone la flecha hacia el sitio que toca. |
| Consejo en el instructor | Al abrir un instructor de clase: una lista numerada con *aprender*, *saltar* o *más tarde* para cada hechizo, y el motivo. Ignora un hechizo una vez (`/tm ignorar 3`) y no se te vuelve a recomendar, en ningún rango. Guarda la reserva de oro que tú elijas. |
| Consejo en el vendedor | Al abrir un vendedor: qué vender (y más o menos por cuánto), qué guardar y qué merece la pena en la casa de subastas. |
| Estrategia de subida | `/tm estrategia` lista las zonas que te van por nivel, cada una marcada como *fácil*, *normal* o *difícil*. Elige una (`/tm zona 2`) o deja que elija TrailMate (`/tm zona auto`). |
| Planificador de viajes | La forma más rápida de llegar a una zona: compara ir andando, los vuelos que tienes aprendidos, la piedra de hogar si está lista, y barcos o zepelines entre continentes (por ejemplo, de Orgrimmar a Grom'gol). |
| Aprende mientras juegas | Su propio atlas, compartido por tus personajes: quién da y quién recoge cada misión, instructores, vendedores, posaderos y maestros de vuelo, según lo que te ha enseñado el juego. |
| Chat con el compañero | `/tm chat` abre una ventana pequeña para hablar con tu compañero de IA sobre tu personaje. Tu pregunta va con tu estado actual (nivel, zona, plan, diario, siguiente talento), nunca con nombres. Necesita el programa puente en tu PC (mira más abajo). El compañero no tiene herramientas: solo contesta. |
| Icono del compañero | El icono es una medalla con aro dorado, una huella blanca y un sendero. El sendero toma el color de tu compañero de IA (`/tm compañero claude` o `chatgpt`). |
| Autotest | `/tm test` comprueba todo lo que se puede comprobar sin que hagas nada y escribe líneas PASS o FAIL en la pestaña Registro, listas para copiar. No cambia nada. |
| Panel y registro | `/tm` o el botón del minimapa abre un panel con las pestañas Ruta, Zonas, Instructor, Bolsas y Registro. Todo lo que dice TrailMate se guarda en el registro, que puedes seleccionar y copiar. |

El addon sale en el idioma de tu juego: inglés y español (los idiomas en los que se prueba), y alemán, francés, italiano, portugués (Brasil), ruso, coreano y chino (simplificado y tradicional), traducidos con IA: se agradecen correcciones (mira [CONTRIBUTING.es.md](CONTRIBUTING.es.md)). Los nombres de misiones y personajes los da el propio juego; las notas de las guías siguen en inglés.

## Instalación

1. Descarga `TrailMate-<versión>.zip` de la última [versión publicada](https://github.com/zxxdev/TrailMate/releases) y descomprímelo en `World of Warcraft/_forever_/Interface/AddOns/` (queda ahí una carpeta `TrailMate`). Lo que cambia en cada versión está en [CHANGELOG.md](CHANGELOG.md) (en inglés).
2. Reinicia el juego (después de una actualización con imágenes nuevas, `/reload` no basta).
3. Pulsa el botón de TrailMate en el minimapa o escribe `/tm`. `/tm ayuda` lista los comandos; funcionan en inglés y en español (`/tm guide` o `/tm guía`).

### El chat con el compañero (opcional)

El addon no puede conectarse a internet, así que un programa pequeño en tu PC, `trailmate-bridge`, lleva los mensajes. Lee las preguntas que el juego guarda en su fichero de teclas y escribe las respuestas en unos addons pequeños que hacen de buzón. El cómo y el porqué están en el [ADR 0001](docs/adr/0001-companion-bridge.md) (en inglés); la idea viene de [Witchcraft](https://github.com/Geraldlol/witchcraft).

0. Descarga `trailmate-bridge.exe` de la misma [versión publicada](https://github.com/zxxdev/TrailMate/releases) (lo compila la CI a partir de este repositorio).
1. Inicia sesión una vez en Claude Code en una terminal (`claude`), con tu propia cuenta.
2. Crea los buzones y reinicia el juego:
   `trailmate-bridge init --game "C:\Program Files (x86)\World of Warcraft\_forever_"`
3. Mientras juegas, déjalo en marcha:
   `trailmate-bridge run --game "C:\Program Files (x86)\World of Warcraft\_forever_"`
   Añade `--companion echo` para comprobar el enlace sin preguntar a ningún modelo.
4. En el juego, una vez: `/tm chat local`. Mientras las teclas se sincronizan con los servidores de Blizzard, el juego no las escribe en tu PC y el puente no ve nada. `/tm chat sync` vuelve a activar la sincronización.
5. `/tm chat` y escribe. Si algo se queda parado, `/tm chat diag` dice qué tiene cada tecla.

El chat usa las teclas `Ctrl+Alt+Mayús+F1` a `F8` mientras sale un mensaje, y las deja libres después. Nunca toca una tecla que uses tú.

## Comandos

| Comando | Qué hace |
|---|---|
| `/tm guía [número\|siguiente\|auto\|no]` · `/tm guide` | Lista las guías, elige una, pasa a la siguiente, deja que elija TrailMate o planifica con tu diario |
| `/tm chat [pregunta]` | Habla con tu compañero de IA (necesita `trailmate-bridge` en tu PC) |
| `/tm mazmorra [número]` · `/tm dungeon` | Mazmorras para tu nivel, o un plan para una (primero las misiones, luego la entrada) |
| `/tm mazmorra ir [número]` · `/tm dungeon go` | El camino a la mazmorra de tu grupo (o a una de la lista), con sus misiones para coger de camino; la guía espera |
| `/tm clase [número]` · `/tm class` | Misiones de clase que puedes coger ya, o ir a por una |
| `/tm diario` · `/tm questlog` | Prepara un plan con tu diario de misiones |
| `/tm elegir <n>` · `/tm pick` | Haz ahora el paso n de la lista |
| `/tm salta` · `/tm skip` | Salta el paso actual |
| `/tm hecho` · `/tm done` | Marca el paso actual como hecho |
| `/tm deshaz` · `/tm undo` | Deshace la última marca |
| `/tm talentos` · `/tm talents` | Abre tus talentos y dice el siguiente |
| `/tm instructor` · `/tm trainer` | Consejo en el instructor abierto |
| `/tm ignorar <n\|nombre>` · `/tm ignore` | No vuelve a recomendar ese hechizo (en ningún rango) |
| `/tm aprendido <n\|nombre>` · `/tm learned` | Deja de recordarte un hechizo que ya tienes |
| `/tm recuperar <nombre>` · `/tm unignore` | Vuelve a recomendar un hechizo ignorado |
| `/tm ignorados` · `/tm ignored` | Lista los hechizos ignorados |
| `/tm vender` · `/tm vendor` | Qué vender, guardar o subastar |
| `/tm buscar instructor\|vendedor\|reparar\|vuelo` · `/tm find` | Flecha al más cercano que haya visto TrailMate |
| `/tm plan` | Flecha de vuelta al plan |
| `/tm estrategia` · `/tm strategy` | Las mejores zonas para tu nivel, con su dificultad |
| `/tm zona <n>\|auto` · `/tm zone` | Elige la zona donde subir, o deja que elija TrailMate |
| `/tm rastro si\|no\|ver\|exportar\|borrar` · `/tm trail` | Aprende los caminos que recorres y los sigue |
| `/tm flecha si\|no` · `/tm arrow` | Muestra u oculta la flecha |
| `/tm compañero claude\|chatgpt\|ninguno` · `/tm companion` | Color del icono según tu compañero de IA |
| `/tm estado` · `/tm status` | Resumen del personaje |
| `/tm rastreos si\|no` · `/tm tracking` | Aprende o salta los rastreos del cazador |
| `/tm reserva <oro>` · `/tm reserve` | Oro que el consejo del instructor nunca gasta |
| `/tm auto on\|off` | Rehace el plan solo cuando se acaba |
| `/tm mostrar` / `/tm ocultar` | Muestra u oculta la ventana |
| `/tm minimapa` | Muestra u oculta el botón del minimapa |
| `/tm opciones` | La página de TrailMate en Esc > Opciones > AddOns |
| `/tm borrar` · `/tm clear` | Quita el plan |
| `/tm vista si\|no` · `/tm preview on\|off` | Dejar la vista previa del paso fija junto a la ventana, o solo al pasar el ratón |
| `/tm rendimiento` · `/tm perf` | Medir durante un minuto lo que gasta TrailMate (CPU y memoria), en el registro |
| `/tm test` | Autotest, escrito en el registro |
| `/tm diag` | Qué ofrece este cliente, para avisar de fallos (sin datos personales) |

## Cómo funciona

```mermaid
flowchart LR
  E[Eventos del juego] --> A[Adaptador: game/]
  A -->|hechos| C[Núcleo: core/]
  D[Datos: guías, mazmorras, misiones de clase, rutas, campamentos] --> C
  C -->|paso actual, consejos| A
  A --> U[Ventana, flecha, marcas en el mapa]
  A <-->|fichero de teclas, addons buzón| B[trailmate-bridge en el PC]
  B --> M[Compañero de IA, sin herramientas]
```

- `TrailMate/core/` es Lua 5.1 sin la API del juego: el formato del plan y su validador, el motor de pasos, el planificador del diario, las guías, los talentos, los viajes, la búsqueda de caminos (Dijkstra sobre los puntos andados) y los consejos del instructor y de las bolsas. Tiene tests completos fuera del juego.
- `TrailMate/game/` es un adaptador fino: lee el juego, convierte los eventos en hechos y dibuja la ventana, la flecha y las marcas del mapa. Antes de usar cada función del juego comprueba que existe, porque este cliente es nuevo.
- `TrailMate/data/` lo generan los scripts de `tools/`; nunca se edita a mano.
- Un plan son **solo datos** y se valida cada vez que se carga, así que nunca puede llevar código.

## De dónde salen los datos

- Las guías siguen el orden de las guías de subida de la comunidad para Forever hechas para [Guidelime](https://github.com/max-ri/Guidelime) (las guías TUGs). Las 1777 misiones que usan se han comprobado en la base de datos de Forever de Wowhead: las tres que no están se quitan.
- Los sitios de quien da cada misión, de los objetivos y de las entregas salen de la base de datos de misiones de [Questie](https://github.com/Questie/Questie) para Forever. TrailMate coge el punto de aparición más central de cada personaje u objeto.
- El modelo 3D de cada objeto de misión (un cofre, una urna) une dos fuentes: su apariencia, de la tabla de objetos de [cMaNGOS classic-db](https://github.com/cmangos/classic-db), y el fichero de modelo de esa apariencia, de los datos del propio cliente de Forever, leídos en [wago.tools](https://wago.tools).
- Las entradas de las mazmorras (en coordenadas de Forever), el nivel de sus enemigos y sus misiones salen de la misma base de datos; `tools/build_dungeons.lua` escribe `TrailMate/data/Dungeons.lua`. El rango de una mazmorra va del nivel que tienen la mayoría de sus enemigos a su jefe más fuerte.
- Las misiones de clase son las de la base de datos que son para una sola clase, hasta el nivel 59; `tools/build_class_quests.lua` escribe `TrailMate/data/ClassQuests.lua`. Cada misión que elige (`--ids` las lista) se comprobó con la base de datos de Wowhead para Forever el 2026-11-22: la única que no tiene se deja fuera, con una nota en el generador.
- `tools/build_guides.lua` junta las dos cosas en `TrailMate/data/Guides.lua`. Cuando TrailMate ve en el juego a quien da una misión, gana el sitio que ha visto.

## Desarrollo

El addon necesita Lua 5.1 y LuaRocks; el puente, Go (sin más dependencias).

```bash
luarocks install --local busted 2.3.0-1
luarocks install --local luacheck 1.2.0-1
luacheck .
busted
cd bridge && go vet ./... && go test ./...
```

Las imágenes se dibujan con código, así que los tests las comprueban y se pueden rehacer cuando haga falta:

```bash
lua tools/make_arrow.lua   # media/Arrow.tga: la flecha, 128 ángulos
lua tools/make_icon.lua    # media/Icon*.tga: la medalla con la huella, una por compañero
lua tools/make_pin.lua     # media/Pin.tga: el alfiler del mapa
lua tools/make_ring.lua    # media/Ring.tga, Glow.tga: la marca del mapa de vuelos
lua tools/make_chevron.lua # media/Chevron.tga, ChevronGlow.tga: los chevrones bajo el aviso del mapa de vuelos y su brillo
```

## Próximos pasos

- Que TrailMate decida por sí mismo qué hacer (la base de datos de misiones, tu diario y el compañero de IA), con las guías como ayuda opcional.
- Más compañeros (ChatGPT con su propio programa de terminal), y que el compañero proponga planes como datos validados.
- Medir el acierto y el coste de los consejos.

## Problemas conocidos

Vistos en el juego; cada uno tiene su issue en GitHub.

- **La flecha sigue un camino andado antiguo.** Al salir de un sitio, puede seguir los puntos que grabó al entrar, y la vuelta se ve rara.
- **Zonas de misión.** En una misión que se hace en una zona grande, la flecha apunta al centro de la zona: si te mueves un poco dentro, te pide volver al centro. Si la misma misión se puede hacer en otra zona, la flecha sigue apuntando a la primera.
- **Elegir otro paso no se mantiene.** Si eliges otra misión en la ventana (o con `/tm elegir`), el plan vuelve enseguida a su propio orden, aunque estés al lado de la misión que elegiste.
- **El chat con el compañero no está confirmado de punta a punta.** La pregunta llega al puente (con `/tm chat local`); falta ver en el juego que la respuesta vuelve por los addons buzón.

## Limitaciones

- La llegada a un sitio es aproximada: las zonas tienen tamaños distintos y el radio va en unidades del mapa.
- Los sitios de las guías son el punto de aparición central de cada personaje; algunos pasos aún no tienen sitio y solo muestran su texto.
- Todavía no trae caminos andados: hasta que recorres un camino una vez, la flecha apunta en línea recta al objetivo.
- En WoW Forever el juego no les dice a los addons qué misiones hay sin coger ni dónde están los objetivos de las misiones: las guías y el atlas cubren ese hueco.
- El consejo del vendedor usa el nivel de objeto como guía aproximada para el equipo, no sus estadísticas.
- La mazmorra de tu grupo: The Stockade no tiene actividad en el buscador de grupo de Forever, y las mazmorras nuevas de Forever (Hall of Thanes, City of Dalaran, The Drowned City y las demás) aún no están en los datos de TrailMate, así que un grupo para ellas no se ofrece. `/tm mazmorra ir` sigue sirviendo para The Stockade.

## Proyectos relacionados

[Azeroth Companion](https://github.com/nardo86/azeroth-companion) (MIT) abrió el camino de un addon más un programa de escritorio para chatear con una IA dentro del juego. [Witchcraft](https://github.com/Geraldlol/witchcraft) (MIT) descubrió cómo llevar mensajes en los dos sentidos sin recargar en este cliente; el puente de TrailMate toma esa idea con código propio y no le da herramientas al modelo. TrailMate es ante todo un entrenador, y funciona sin ninguna IA.

## Darme las gracias en el juego

TrailMate es gratis. Si te ayuda a subir de nivel y quieres darme las gracias en el juego, se agradece oro u objetos por correo a **Zeus Volkanov**, de la Horda, en el servidor de Europa de WoW Forever.

## Licencia

[MIT](LICENSE).
