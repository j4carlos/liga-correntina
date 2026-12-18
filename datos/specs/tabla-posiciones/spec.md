# Tabla de posiciones

**Módulo:** datos
**Estado:** implementada

## Problema
El usuario necesita conocer la tabla de posiciones del torneo de fútbol a partir de los datos de partidos en CSV, ordenada por puntos, diferencia de gol y goles a favor, incluyendo además la cantidad de partidos pendientes entre paréntesis respecto al equipo con más partidos jugados.

## Decisiones
- 3 puntos por partido ganado, 1 por empatado, 0 por perdido.
- Desempate: diferencia de gol, luego goles a favor, luego alfabético por nombre de equipo.
- Partidos sin jugar (`NULL` en goles) se ignoran para el cálculo de posiciones y partidos jugados.
- Se agrega la cantidad de partidos pendientes entre paréntesis: `partidos_faltantes = max_partidos_jugados - partidos_jugados`.
- Columnas de salida: equipo, partidos_jugados, ganados, empatados, perdidos, goles_a_favor, goles_en_contra, diferencia_gol, puntos, partidos_faltantes (o formateado según convenga en la vista/función SQL).

## Historias de usuario

| ID | Como | Quiero | Para |
|---|---|---|---|
| HU-1 | usuario del sistema | consultar la tabla de posiciones con puntos y estadísticas | ver cómo va el torneo |
| HU-2 | usuario del torneo | ver los partidos pendientes de cada equipo en la tabla | saber cuántos partidos le faltan jugar respecto al líder de partidos |

## Criterios de aceptación

| ID | Historia | Dado | Cuando | Entonces |
|---|---|---|---|---|
| CA-1 | HU-1 | que hay partidos jugados cargados | se consulta la tabla de posiciones | se obtienen los equipos ordenados por puntos, diferencia de gol y goles a favor con sus estadísticas |
| CA-2 | HU-2 | que algunos equipos tienen menos partidos jugados que otros | se consulta la tabla de posiciones | se muestra la cantidad de partidos pendientes entre paréntesis respecto al que más partidos jugó |

## Fuera de alcance
- Interfaz gráfica o web.
- Historial de posiciones por fecha.
