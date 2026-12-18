# Plan: Tabla de posiciones

**Módulo:** datos
**Spec:** `spec.md`

## Archivo de código
- `liga.py` y `sql/posiciones.sql`

## Enfoque
Crear una consulta SQL (`sql/posiciones.sql`) que agrupe los partidos por equipo (tanto local como visitante), calcule los resultados, puntos, diferencia de gol y determine el máximo de partidos jugados para calcular los pendientes. Exponer la función `posiciones(base)` en `liga.py`.

## Estándares que aplican
- Estándares del módulo `datos`: SQL en `sql/`, lógica en `liga.py`, tests en `tests/test_liga.py`.
- Nombres claros en SQL y snake_case en Python.

## Riesgos y casos borde
- Equipos que no jugaron ningún partido o que solo jugaron como local o visitante.
- Divisibilidad / cálculo correcto del máximo de partidos jugados mediante subconsulta o CTE en SQLite.
