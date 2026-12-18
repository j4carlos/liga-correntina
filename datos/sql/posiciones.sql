WITH todos AS (
    SELECT local AS equipo,
           CASE WHEN goles_local > goles_visitante THEN 1 ELSE 0 END AS g,
           CASE WHEN goles_local = goles_visitante THEN 1 ELSE 0 END AS e,
           CASE WHEN goles_local < goles_visitante THEN 1 ELSE 0 END AS p,
           goles_local AS gf,
           goles_visitante AS gc
    FROM partidos
    WHERE goles_local IS NOT NULL AND goles_visitante IS NOT NULL
    UNION ALL
    SELECT visitante AS equipo,
           CASE WHEN goles_visitante > goles_local THEN 1 ELSE 0 END AS g,
           CASE WHEN goles_visitante = goles_local THEN 1 ELSE 0 END AS e,
           CASE WHEN goles_visitante < goles_local THEN 1 ELSE 0 END AS p,
           goles_visitante AS gf,
           goles_local AS gc
    FROM partidos
    WHERE goles_local IS NOT NULL AND goles_visitante IS NOT NULL
),
agrupado AS (
    SELECT equipo,
           COUNT(*) AS pj,
           SUM(g) AS ganados,
           SUM(e) AS empatados,
           SUM(p) AS perdidos,
           SUM(gf) AS gf,
           SUM(gc) AS gc,
           SUM(gf) - SUM(gc) AS dg,
           SUM(g * 3 + e * 1) AS pts
    FROM todos
    GROUP BY equipo
),
max_pj AS (
    SELECT MAX(pj) AS max_pj FROM agrupado
)
SELECT a.equipo,
       a.pj,
       a.ganados,
       a.empatados,
       a.perdidos,
       a.gf,
       a.gc,
       a.dg,
       a.pts,
       (m.max_pj - a.pj) AS faltantes
FROM agrupado a
CROSS JOIN max_pj m
ORDER BY a.pts DESC, a.dg DESC, a.gf DESC, a.equipo ASC;