# Datos: tabla de posiciones

**Pedido:** "Quiero la tabla de posiciones del torneo."

- Datos: `data/partidos.csv` (los goles vacíos son partidos sin jugar).
- Dónde: una consulta nueva `sql/posiciones.sql` y su función en `liga.py`.
- Ejemplo a seguir: `sql/goles_por_fecha.sql` y `tests/test_liga.py`.
- E2E: en `tests/`, marcado con `@pytest.mark.e2e`.

#### Cómo probar
```python
from liga import cargar, posiciones
base = cargar()
for fila in posiciones(base):
    print(fila)
```

#### Implementación
Se calcula la tabla de posiciones con puntos (`3 x ganados + 1 x empatados`), diferencia de gol y goles a favor, ordenada por puntos desc, DG desc, GF desc y nombre asc. Se muestran partidos jugados, ganados, empatados, perdidos, goles a favor y en contra, diferencia de gol, puntos, y partidos faltantes respecto al que más partidos jugó. La columna "partidos faltantes" se mostrará entre paréntesis.

#### Criterios que pasan
- CA-1: La función `posiciones(base)` retorna la tabla calculada, ordenada por puntos, diferencia de gol y goles a favor.
- CA-2: Incluye la cantidad de partidos pendientes entre paréntesis.
- HU-1: La consulta devuelve estadísticas por equipo (PJ, ganados, empatados, perdidos, GF, GC, DG, puntos).
- HU-2: Se calculan y muestran los partidos faltantes en cada fila.
