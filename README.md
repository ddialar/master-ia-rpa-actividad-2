# Actividad 2 (Grupal): Planificación para un rover marciano

Proyecto de la asignatura **Razonamiento y Planificación Automática** (Máster en Inteligencia Artificial, UNIR).

El objetivo es especificar en PDDL un problema del mundo real, resolverlo con un planificador **satisfactorio (no óptimo)** y analizar la ejecución del planificador: tipo de búsqueda, coste, nodos generados y expandidos, tiempo y memoria.

---

## 📚 Descripción del dominio

El proyecto parte del dominio **Rovers** de la International Planning Competition de ICAPS 2006 (Gerevini et al., 2006).

El dominio modela uno o más _rovers_ (vehículos autónomos de exploración) situados sobre un planeta o satélite. Los rovers pueden:

- desplazarse entre _waypoints_,
- analizar muestras de suelo y de roca,
- tomar imágenes de objetivos en distintos modos,
- transmitir los datos obtenidos a la Tierra a través de un _lander_ (vehículo estático de descenso).

El objetivo de cada problema es que se comunique la información de determinados análisis e imágenes.

---

## 📦 Estructura del repositorio

```
.
├── README.md                          # Este documento
├── docs/
│   ├── ejemplos_lab_01/               # Archivos de ejemplo explicados en clase
│   ├── img/                           # Imágenes empleadas en el descriptor de la práctica
│   ├── planners/                      # Archivos PDF definiendo planners
│   └── DescriptorActividad.md         # Requisitos para la realización de la actividad
└── src/
    ├── rovers_dominio.pddl            # Dominio base (proporcionado)
    ├── robers_problema.pddl           # Problema base (proporcionado)
    ├── rovers_parte2.1_problema.pddl  # Parte 2.1 (ENTREGABLE)
    ├── rovers_parte2.2_problema.pddl  # Parte 2.2 (ENTREGABLE)
    ├── rovers_parte4_dominio.pddl     # Parte 4, dominio (ENTREGABLE)
    └── rovers_parte4_problema.pddl    # Parte 4, problema (ENTREGABLE)
```

> **Importante:** los nombres de fichero son los exactos del enunciado y **no deben cambiarse**. Esto incluye `robers_problema.pddl`, que se proporciona así con la actividad. La rúbrica penaliza las partes 2, 3 y 4 si los entregables no tienen el nombre exacto.

### Correspondencia dominio/problema

| Problema                        | Dominio                      |
| ------------------------------- | ---------------------------- |
| `robers_problema.pddl`          | `rovers_dominio.pddl`        |
| `rovers_parte2.1_problema.pddl` | `rovers_dominio.pddl`        |
| `rovers_parte2.2_problema.pddl` | `rovers_dominio.pddl`        |
| `rovers_parte4_problema.pddl`   | `rovers_parte4_dominio.pddl` |

### ⚠️ Comando requerido

Para asegurar que en los archivos PDDL no se cuela ningún carácter que pudiera hacer fallar la ejecución de los planificadores, se ha implementando un script, en el Git Hook `pre-push`, que valida el código implementado en el directorio `/src` y cancela cualquier subida de código que no pase la validación.

Con cada clonado del repositorio, es necesario activar los hooks para el proyecto. De este modo, el comando a ejecutar es el siguiente:

```sh
git config core.hooksPath .githooks
```

### Distribución de ramas

Para asegurar cada parte de la actividad solicitada, el repositorio se ha dividido en las siguientes ramas:

| Rama   | Funcionalidad          |
| ------ | ---------------------- |
| `main` | Rama raíz del proyecto |

A la hora de aportar nuevo contenido al repositorio, se seguirá Git Flow, es decir:

1. Movernos a la rama origen a partir de la cual queramos empezar a trabajar.
2. Crear una rama.
3. Realizar las modificaciones que consideremos necesarias.
4. Validar su funcionamiento en local.
5. Guardar los cambios y hacer `commit` en la rama local.
6. Subir los cambios al repositorio.
7. Crear una PR, cumplimentando la plantilla definida.

Una vez creada la PR, la misma deberá ser aprobada por tantos miembros del equipo como se hayan definido.

---

## 🔐 Restricciones técnicas

| Restricción                      | Detalle                                                                                                                                                                           |
| -------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Versión de PDDL**              | Solo **PDDL 1.2**. Requisitos permitidos: `:strips` y `:typing`; `:equality` solo si está justificado.                                                                            |
| **Sin fluents numéricos**        | No se permiten `:functions`, `increase`/`decrease`, comparaciones numéricas (`<`, `>`, ...) ni `:metric`.                                                                         |
| **Contadores**                   | Los valores acotados, como los niveles de batería (`b0`, `b1`, `b2`, ...), se modelan con objetos encadenados (_capacity numbers_), nunca con números.                            |
| **Solo ASCII**                   | Ni tildes, ni `ñ`, ni `¿ ¡`, ni ningún carácter no ASCII en los `.pddl`, **incluidos los comentarios**. Si los hay, la ejecución remota falla y la actividad no se puede evaluar. |
| **Código en inglés**             | Identificadores y comentarios en inglés. Las únicas palabras en español permitidas son las de los nombres de fichero.                                                             |
| **Planificadores de referencia** | `BFWS-dual-ff-parser` y/o `lama-first`. Los entregables se prueban automáticamente con ellos.                                                                                     |

Para comprobar que no hay caracteres no ASCII (si no sale nada, los ficheros están limpios):

```bash
grep -nP '[^\x00-\x7F]' src/*.pddl
```

---

## 🚀 Entorno de desarrollo y ejecución

### Visual Studio Code (recomendado)

1. Instala [Visual Studio Code](https://code.visualstudio.com/).
2. Instala la extensión **Planning Domain Description Language Support** de Jan Dolejsi.
3. Configura el planificador remoto con la URL:

   ```
   https://solver.planning.domains:5001/package
   ```

4. Selecciona el planificador con `Ctrl+Alt+P` (`BFWS-dual-ff-parser` o `lama-first`).
5. Ejecuta con `Ctrl+P` (`⌘+P` en macOS), elige el dominio y el problema correspondientes y **no añadas opciones de ejecución**.

### Alternativa en línea

Abre [editor.planning.domains](https://editor.planning.domains), carga el dominio y el problema y usa el plugin _Solver_.

### Validación

Cada plan obtenido se valida con **VAL** (plugin de planning.domains o binario local):

```bash
Validate -v src/rovers_dominio.pddl src/robers_problema.pddl /tmp/robers_problema.plan
```

Los planes no se guardan en el repositorio. Sus métricas se recogen en la tabla de resultados (§7).

---

## 🎯 Partes de la actividad

### Parte 1. Entorno y conceptos básicos

1. Evidenciar, con capturas, la instalación o ejecución en línea del entorno.
2. **Encadenamiento hacia delante:** acciones instanciadas (acción y valores de los parámetros) ejecutables en el primer paso desde el estado inicial.
3. **Encadenamiento hacia atrás:** acciones consideradas en el primer paso a partir del objetivo, con los valores de sus parámetros.
4. Ejecutar un planificador sobre el problema base y analizar el plan y la traza, citando el artículo del planificador.

En los apartados 2 y 3 hay que explicar brevemente cómo se ha llegado a la respuesta, no solo enumerar acciones.

### Parte 2. Modificación del estado inicial y los objetivos

Solo se modifica el fichero de problema. Los casos 2.1 y 2.2 parten **cada uno por separado** del problema base.

**Caso 2.1** (`rovers_parte2.1_problema.pddl`):

- Nuevo waypoint conectado con dos waypoints existentes, de forma que el rover pueda moverse a él.
- El nuevo waypoint contiene una muestra de suelo y una de roca.
- Objetivos para comunicar la información de ambas muestras.
- Objetivo adicional: el rover termina en `waypoint1`.

**Caso 2.2** (`rovers_parte2.2_problema.pddl`):

- Nuevo `rover1` capaz de moverse y tomar fotografías.
- `rover0` **no se modifica**.
- `rover1` tiene su propia batería, cargada inicialmente al nivel `b2`.
- Objetivos para comunicar todas las muestras de roca y suelo del problema y las fotografías de todos los objetivos en los tres modos.

Los cambios deben ir comentados en el código (en inglés y ASCII) y explicados en la memoria.

### Parte 3. Ejecución y evaluación del planificador

- **Caso 2.1 frente al caso base:** ¿hace el rover algún movimiento innecesario? ¿Por qué?
- **Caso 2.2 frente al caso base:** ¿usa el plan el `rover1`? ¿Lo hace de la mejor forma posible? ¿Por qué ocurre?

### Parte 4. Modificación del dominio

Se parte del dominio base (o de los casos anteriores) y se crean `rovers_parte4_dominio.pddl` y `rovers_parte4_problema.pddl`. Hay que:

1. Representar que solo algunos waypoints son físicamente adecuados para que el lander se use en ellos.
2. Impedir que el lander se use si no está en un waypoint adecuado, adaptando los operadores necesarios.
3. Añadir un operador de **remolque**: dos rovers **diferentes** desplazan el lander de un waypoint a otro.
   - Restricciones similares a las del movimiento normal.
   - Consume batería de **ambos** rovers.
   - Los tres vehículos empiezan y terminan en el mismo waypoint.

Requisitos adicionales:

- Los cambios deben ser **genéricos**: independientes del número y nombre de rovers y landers.
- El problema de prueba debe definir **más de un rover** y hacer que se usen los nuevos elementos.
- Las modificaciones del dominio deben ir comentadas para que sea fácil localizarlas.

> **Nota PDDL 1.2:** sin `:negative-preconditions`, que dos rovers sean distintos debe expresarse con una alternativa válida en 1.2, como un predicado estático declarado en el estado inicial o `:equality` justificado. La opción elegida se documenta en §6.

---

## 🧠 Decisiones de modelado

_Pendiente de completar a medida que avance el trabajo._

| Decisión                                                           | Alternativas consideradas | Elección y motivo |
| ------------------------------------------------------------------ | ------------------------- | ----------------- |
| Waypoints aptos para el lander (parte 4)                           |                           |                   |
| Uso del lander solo en waypoints aptos (parte 4)                   |                           |                   |
| Garantizar que los dos rovers del remolque son distintos (parte 4) |                           |                   |
| Consumo de batería en el remolque (parte 4)                        |                           |                   |
| Requisitos PDDL declarados                                         |                           |                   |

---

## 🏆 Resultados

En cada ejecución hay que registrar siempre:

- qué planificador se ha usado,
- qué se sabe de la configuración usada,
- qué búsqueda o búsquedas ha ejecutado,
- el coste del plan,
- los nodos generados y expandidos, si se dispone del dato.

No hace falta listar las acciones del plan, pero sí comentar el plan en general y sus aspectos relevantes.

| Problema                   | Dominio                 | Planificador | Búsqueda | Coste del plan | Nodos generados | Nodos expandidos | Tiempo | VAL |
| -------------------------- | ----------------------- | ------------ | -------- | -------------- | --------------- | ---------------- | ------ | --- |
| `robers_problema`          | `rovers_dominio`        |              |          |                |                 |                  |        |     |
| `rovers_parte2.1_problema` | `rovers_dominio`        |              |          |                |                 |                  |        |     |
| `rovers_parte2.2_problema` | `rovers_dominio`        |              |          |                |                 |                  |        |     |
| `rovers_parte4_problema`   | `rovers_parte4_dominio` |              |          |                |                 |                  |        |     |

---

## 📄 Entregables

### Código

Los cuatro ficheros, con estos nombres exactos:

- `rovers_parte2.1_problema.pddl`
- `rovers_parte2.2_problema.pddl`
- `rovers_parte4_dominio.pddl`
- `rovers_parte4_problema.pddl`

El código debe ser, al menos en parte, de autoría propia. Si se reutilizan elementos de otros dominios publicados, hay que referenciarlos dejando clara la aportación original.

### Memoria (PDF independiente)

- Estructurada en las cuatro partes de la actividad.
- Dificultades encontradas, especialmente con la instalación o la ejecución.
- Apéndice con al menos una captura de la salida del planificador.
- Referencias en formato APA.
- **Declaración de uso de IA generativa**: un párrafo que resuma qué se ha hecho con IA y de qué forma.
- Formato: Calibri o similar, 12 pt, interlineado 1,5.
- Extensión máxima de **8 páginas**, sin contar carátula ni apéndices.

### Comprobaciones antes de entregar

- [ ] Los cuatro archivos de código entregables tienen el nombre exacto.
- [ ] Todos los ficheros son PDDL 1.2 válido, sin fluents numéricos ni funciones.
- [ ] El `grep` de §3 no devuelve nada: ni tildes ni caracteres no ASCII.
- [ ] Cada pareja dominio/problema se resuelve con `BFWS-dual-ff-parser` y/o `lama-first`.
- [ ] VAL valida todos los planes.
- [ ] La tabla de resultados (§7) está completa.
- [ ] La memoria cumple el formato y la extensión e incluye la declaración de uso de IA.

---

## 🔍 Referencias

- Dolejsi, J. (2024). _Planning Domain Description Language Support_ [Extensión de Visual Studio Code]. Visual Studio Marketplace. https://marketplace.visualstudio.com/items?itemName=jan-dolejsi.pddl
- Gerevini, A., Dimopoulos, Y., Haslum, P. y Saetti, A. (2006). _The International Planning Competition_. ICAPS. https://ipc06.icaps-conference.org/deterministic/
- Green, A. (s. f.). _PDDL 1.2_. Planning.wiki - The AI Planning & PDDL Wiki. https://planning.wiki/ref/pddl
- Lipovetzky, N. y Geffner, H. (2017). Best-first width search: Exploration and exploitation in classical planning. _Proceedings of the AAAI Conference on Artificial Intelligence, 31_(1).
- McDermott, D., Ghallab, M., Howe, A., Knoblock, C., Ram, A., Veloso, M., Weld, D. y Wilkins, D. (1998). _PDDL - The Planning Domain Definition Language_ (Technical Report CVC TR-98-003). Yale Center for Computational Vision and Control.
- Microsoft. (2024). _Visual Studio Code_. https://code.visualstudio.com/
- Muise, C., Pommerening, F., Seipp, J. y Katz, M. (2022). PLANUTILS: Bringing planning to the masses. _ICAPS 2022 System Demonstrations_.
- Richter, S. y Westphal, M. (2010). The LAMA planner: Guiding cost-based anytime planning with landmarks. _Journal of Artificial Intelligence Research, 39_, 127-177. https://arxiv.org/abs/1401.3839
- Richter, S., Westphal, M. y Helmert, M. (2011). LAMA 2008 and 2011. En _The 2011 International Planning Competition: Description of Participating Planners_ (pp. 50-54).

---

## 🔥 Resolución

### Parte 1 - Instalación, prueba del entorno de desarrollo y conceptos básicos

#### Apartado 2 - Planificador de encadenamiento hacia delante

Las acciones instanciadas en un primer paso por un planificador que opera mediante encadenamiento hacia delante, partiendo desde el estado inicial del problema, son las siguientes:

```pddl
navigate-bat(rover0, waypoint1, waypoint2, bat0, b4, b2, b1)
navigate-bat(rover0, waypoint1, waypoint3, bat0, b4, b2, b1)
sample_rock(rover0, rover0store, waypoint1)
calibrate(rover0, camera0, objective1, waypoint1)
```

#### Apartado 3 - Planificador de encadenamiento hacia atrás

Para un planificador que opere mediante encadenamiento hacia atrás, las acciones consideradas en un primer paso a partir del objetivo (goal) y sus valores de los parámetros, serían las siguientes:

```pddl
communicate_soil_data(rover0, general, waypoint2, waypoint0, waypoint2)
communicate_soil_data(rover0, general, waypoint2, waypoint1, waypoint2)
communicate_soil_data(rover0, general, waypoint2, waypoint3, waypoint2)


communicate_rock_data(rover0, general, waypoint3, waypoint0, waypoint2)
communicate_rock_data(rover0, general, waypoint3, waypoint1, waypoint2)
communicate_rock_data(rover0, general, waypoint3, waypoint3, waypoint2)


communicate_image_data(rover0, general, objective1, high_res, waypoint0, waypoint2)
communicate_image_data(rover0, general, objective1, high_res, waypoint1, waypoint2)
communicate_image_data(rover0, general, objective1, high_res, waypoint3, waypoint2)
```

#### Apartado 4 - Ejecución del planificador

| Elemento             | BFWS                                                                                                                       | LAMA-firts                                                                                                                |
| -------------------- | -------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------- |
| Planificador         | Dual-BFWS con analizador FF (dual-bfws-ffparser), con servicio remoto solver.planning.domains (Lipovetzky y Geffner, 2017) | LAMA-first sobre Fast Downward (lama-first), con servicio remoto solver.planning.domains (Richter y Westphal, 2010)       |
| Configuración        | Configuración por defecto del servicio.                                                                                    | Configuración por defecto del servicio.                                                                                   |
| Búsquedas ejecutadas | Solo 1-BFWS (anchura 1), que encuentra el plan en la primera fase. No se ejecuta la BFWS completa de respaldo.             | Una única búsqueda greedy best-first perezosa con colas alternas y operadores preferidos. Termina en la primera solución. |
| Coste del plan       | 12 (12 acciones, coste unitario)                                                                                           | 12 (12 acciones, coste unitario)                                                                                          |
| Nodos generados      | 166                                                                                                                        | 230                                                                                                                       |
| Nodos expandidos     | 113                                                                                                                        | 44 (83 evaluados y 38 dead ends)                                                                                          |
| Tiempo de búsqueda   | 0,00047 s                                                                                                                  | 0,0038 s                                                                                                                  |

### Parte 2 - Instalación, prueba del entorno de desarrollo y conceptos básicos

#### Caso 2.1 Nuevo waypoint (`rovers_parte2.1_problema.pddl`):

```pddl
(define (problem roverprob-parte-2-1)
  (:domain Rover-battery)
  (:objects
    ...
    waypoint0 waypoint1 waypoint2 waypoint3 waypoint4 - Waypoint ; incluimos el waypoint4
    ...
  )
  (:init
    ...
    (visible waypoint4 waypoint0) ; enlazamos el waypoint4 con el waypoint0
    (visible waypoint0 waypoint4) ; enlazamos el waypoint0 con el waypoint4
    (visible waypoint4 waypoint1) ; enlazamos el waypoint4 con el waypoint1
    (visible waypoint1 waypoint4) ; enlazamos el waypoint1 con el waypoint4
    ...
    (at_soil_sample waypoint4) ; el waypoint4 tiene una muestra de suelo
    (at_rock_sample waypoint4) ; el waypoint4 tiene una muestra de roca
    ...
    (can_traverse rover0 waypoint4 waypoint0) ; el rover0 puede ir del waypoint4 al waypoint0
    (can_traverse rover0 waypoint0 waypoint4) ; el rover0 puede ir del waypoint0 al waypoint4
    (can_traverse rover0 waypoint4 waypoint1) ; el rover0 puede ir del waypoint4 al waypoint1
    (can_traverse rover0 waypoint1 waypoint4) ; el rover0 puede ir del waypoint1 al waypoint4
    ...
  )

  (:goal
    (and
      ...
      (communicated_soil_data waypoint4) ; el waypoint4 puede comunicar datos de suelo
      (communicated_rock_data waypoint4) ; el waypoint4 puede comunicar datos de rocas
      (at rover0 waypoint1) ; el rover0 debe estar en el waypoint1 al final
    )
  )
)
```

### Parte 3. Ejecución y evaluación del planificador

#### Caso 2.1 frente al caso base: ¿hace el rover algún movimiento innecesario? ¿Por qué?

No. El número de movimientos es el mínimo posible para este mapa.

| Elemento             | BFWS                                                                                                          | LAMA-firts                                                                                                         |
| -------------------- | ------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------ |
| Planificador         | Mismo que en tabla1                                                                                           | Mismo que en tabla1                                                                                                |
| Configuración        | Configuración por defecto, sin opciones adicionales. Grounding: 106 acciones, 47 fluents y 6 metas            | Translator: 85 de 106 operadores necesarios, 18 variables SAS+, 42 hechos, 6 metas. 27 landmarks y 36 ordenaciones |
| Búsquedas ejecutadas | 1) 1-BFWS: falla (NOTFOUND). 2) BFWS (novel, land, h_add/ff) con 15 landmarks y 25 aristas, encuentra el plan | Una única búsqueda greedy best-first lazy. Termina en la primera solución.                                         |
| Coste del plan       | 24                                                                                                            | 24                                                                                                                 |
| Nodos generados      | 729 (1-BFWS) + 851 (BFWS) = 1.580                                                                             | 1.054                                                                                                              |
| Nodos expandidos     | 602 (1-BFWS) + 158 (BFWS) = 760                                                                               | 177 (346 evaluados, 168 dead ends)                                                                                 |
| Tiempo de búsqueda   | 0,0027 s + 0,0050 s = 0,0077 s                                                                                | 0,0026 s                                                                                                           |

#### Caso 2.2 frente al caso base: ¿Usa el plan el rover1? ¿Lo hace de la mejor forma posible? ¿Por qué ocurre?

Sí, ambos planes usan el rover1 que hace cuatro de las seis fotografías, entre ellas las dos de low_res, y lo hace sin moverse de waypoint1 porque desde ese punto, se ven los dos objetivos y el objetivo de calibración.

| Elemento             | BFWS                                                                                                | LAMA-firts                                                                                                                                             |
| -------------------- | --------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------ |
| Planificador         | Mismo que en tabla1                                                                                 | Mismo que en tabla1                                                                                                                                    |
| Configuración        | Configuración por defecto, sin opciones adicionales. Grounding: 152 acciones, 59 fluents y 12 metas | Translator: 152 de 152 operadores necesarios (no poda ninguno), 35 variables SAS+, 80 hechos, 12 metas. 51 landmarks (4 disyuntivos) y 60 ordenaciones |
| Búsquedas ejecutadas | Solo 1-BFWS, que encuentra el plan en la primera fase                                               | Una búsqueda greedy best-first lazy. Termina en la 1ª solución.                                                                                        |
| Coste del plan       | 45                                                                                                  | 40                                                                                                                                                     |
| Nodos generados      | 772                                                                                                 | 116.117                                                                                                                                                |
| Nodos expandidos     | 399                                                                                                 | 11.175 (29.006 evaluados y 17.830 dead ends)                                                                                                           |
| Tiempo de búsqueda   | 0,0029 s                                                                                            | 0,183 s                                                                                                                                                |

### Parte 4. Modificación del dominio

| Elemento             | BFWS                                                                                                                     | LAMA-firts                                                                                                                           |
| -------------------- | ------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------ |
| Planificador         | Mismo que en tabla1                                                                                                      | Mismo que en tabla1                                                                                                                  |
| Configuración        | Configuración por defecto, sin opciones adicionales. Grounding: 346 acciones (82 en el caso base), 53 fluents y 3 metas. | Translator: 283 de 346 operadores necesarios, 17 variables SAS+, 46 hechos y 3 metas. 22 landmarks (1 disyuntivo) y 32 ordenaciones. |
| Búsquedas ejecutadas | Solo 1-BFWS, que encuentra el plan en la primera fase                                                                    | Una búsqueda greedy best-first lazy. Termina en la 1ª solución.                                                                      |
| Coste del plan       | 15                                                                                                                       | 15                                                                                                                                   |
| Nodos generados      | 295                                                                                                                      | 146                                                                                                                                  |
| Nodos expandidos     | 200                                                                                                                      | 23 (24 evaluados y 0 dead ends)                                                                                                      |
| Tiempo de búsqueda   | 0,0009 s                                                                                                                 | 0,0068 s                                                                                                                             |
| Uso de tow_lander    | Sí. rover0 + rover1, de waypoint2 a waypoint1.                                                                           | Sí. rover0 + rover1, de waypoint2 a waypoint1.                                                                                       |
