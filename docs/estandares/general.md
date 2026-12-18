# Estándares generales

Valen para los 4 módulos. Cada módulo tiene su archivo con lo específico.
Si hay conflicto, gana el del módulo.

## Idioma

- Dominio en **español**: `equipo`, `partido`, `fecha`, `golesLocal`.
- Palabras técnicas en inglés: `handler`, `service`, `repository`, `test`.
- Sin tildes ni ñ en identificadores ni nombres de archivo.
- Comentarios en español, solo para explicar el *por qué*.

## Límites

| Qué | Máximo |
|---|---|
| Líneas por función | 20 |
| Parámetros por función | 3 (si hay más, usar un objeto/record) |
| Anidamiento (`if`/`for`) | 2 niveles |
| Líneas por archivo de código | 150 |
| Líneas por archivo de test | 200 |

Si algo supera el límite, se divide. No se pide permiso para dividir, sí para subir el límite.

## Reglas de código

- Una función hace una cosa y su nombre dice cuál (verbo + objeto: `calcularTabla`).
- Booleanos con prefijo `es`/`tiene`/`hay` (`esLocal`).
- Sin números ni textos mágicos: constante con nombre.
- Sin código comentado, sin `TODO` sin dueño, sin `console.log`/`print` de debug.
- Sin abstracciones "por si acaso": se crea cuando hay dos usos reales.
- Datos de la liga **inventados**; no usar datos reales de equipos o personas.

## Documentación de funciones (Python)

- Documenta todas las funciones y métodos públicos (y las funciones privadas con lógica de negocio no trivial, como cálculo de puntos, desempates o validaciones de fixture) usando el estilo **Google** en *docstrings* (`"""..."""`).
- Cada *docstring* debe incluir:
  1. Resumen breve en la primera línea indicando qué hace la función.
  2. `Args:` con cada parámetro relevante y su propósito (y tipo cuando aporte claridad junto a los *type hints*).
  3. `Returns:` describiendo qué retorna y en qué casos (si aplica).
  4. `Raises:` únicamente cuando la función lance excepciones explícitas o esperadas por la especificación.
- Mantén la documentación fiel a las especificaciones del dominio y a la implementación real; evita inventar comportamientos o rellenar secciones vacías.
- Omite *docstrings* en funciones o propiedades triviales si no agregan información útil.

## Tests

- Un test por criterio de aceptación, con el ID en el nombre (`CA-1`).
- Estructura Dado / Cuando / Entonces (o Arrange / Act / Assert).
- Un test prueba una sola cosa. Sin lógica (`if`, `for`) dentro del test.
- Los tests no dependen del orden ni de otros tests.
- E2E: uno solo por tarea, del caso principal.
- Nunca se cambia un test para que pase.

## Commits y alcance

- Sin commits: lo hace la persona.
- Un módulo por tarea. Un archivo de código por tarea, más sus tests.
