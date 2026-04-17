# Cómo procesar material del curso

Cuando el usuario use `/cargar`, seguí estos pasos para extraer y estructurar correctamente el contenido.

## Tipos de archivo soportados

- **HTML** (evaluativos exportados de Moodle/campus)
- **PDF** (apuntes de clase, guías de ejercicios)
- **TXT / MD** (apuntes propios)
- **Imágenes** (capturas de pantalla de ejercicios)

## Proceso de extracción

### 1. Identificar el tipo de contenido

Al leer el archivo, clasificá cada bloque:

| Tipo | Criterios |
|------|-----------|
| Pregunta de evaluación | Opciones a/b/c/d, o V/F, o "completar" |
| Ejercicio de código | Bloque de código Java sin respuesta explícita |
| Concepto teórico | Definición, explicación sin pregunta asociada |
| TP / Trabajo Práctico | Consignas de implementación |

### 2. Para preguntas de evaluación

Convertí cada pregunta al formato estándar del banco:

```markdown
### P[N] — [TIPO]
**Concepto**: [identificar el concepto Java/POO que evalúa]
**Dificultad**: [estimar: baja/media/alta]
**Fuente**: [nombre del archivo de origen]

**Enunciado**: [copiar enunciado exacto]

[código si aplica]

**Opciones** (si aplica):
- a) ...

**Respuesta correcta**: [si está en el material; si no, deducirla]

**Explicación**:
[si está en el material, copiarla; si no, generarla aplicando las reglas de la materia]

**Conceptos clave**:
- [listar conceptos]
```

### 3. Para ejercicios de código sin respuesta

Si el material tiene código pero sin respuesta explícita:
1. Hacé la traza de ejecución
2. Determiná el output o el error
3. Completá la respuesta y la explicación

### 4. Para conceptos teóricos

Si hay definiciones o explicaciones teóricas nuevas:
1. Verificá si amplían o contradicen el material ya cargado en `topics/`
2. Si es un concepto nuevo, creá una nota al final del archivo de temas correspondiente bajo `## Notas teóricas`
3. Si es un tema completamente nuevo, creá un nuevo archivo en `topics/[tema].md`

### 5. Para TPs

Si es un trabajo práctico con consignas de implementación:
1. Guardalo como referencia en `topics/tps.md` (creá el archivo si no existe)
2. Extraé de las consignas los conceptos que evalúa (ej: "implementar herencia", "usar interfaces")
3. Creá preguntas de comprensión basadas en los objetivos del TP

## Asignación de temas

| Contenido | Archivo destino |
|-----------|----------------|
| POO, herencia, polimorfismo, encapsulamiento, interfaces, clases abstractas, composición | `topics/poo.md` |
| Algoritmos de ordenamiento (bubble, merge, quick, etc.) | `topics/ordenamiento.md` |
| Estructuras de datos (listas, pilas, colas, árboles) | `topics/estructuras.md` |
| Colecciones Java (ArrayList, HashMap, etc.) | `topics/colecciones.md` |
| Generics | `topics/generics.md` |
| Excepciones | `topics/excepciones.md` |
| Tema nuevo no listado | `topics/[nombre_descriptivo].md` |

## Numeración de preguntas

- Cada archivo `topics/*.md` numera sus preguntas en forma independiente (P1, P2, ...)
- Al agregar preguntas nuevas, continuá la numeración desde donde quedó el archivo
- Agregá siempre la fuente (`**Fuente**: nombre_archivo`) para poder rastrear de dónde vino cada pregunta

## Confirmación al usuario

Después de procesar, reportá:
```
Procesé: [nombre del archivo]
Agregué al banco:
- [N] preguntas nuevas en topics/[tema].md (P[x] a P[y])
- [N] conceptos teóricos en topics/[tema].md
Temas identificados: [lista]
```
