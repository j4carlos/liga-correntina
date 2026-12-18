import pytest
from liga import cargar, goles_por_fecha, posiciones


def test_suma_los_goles_de_los_partidos_jugados():
    assert goles_por_fecha(cargar()) == [(1, 10), (2, 8)]


@pytest.mark.e2e
def test_e2e_tabla_posiciones():
    # HU-1 y HU-2: Consulta tabla y partidos faltantes
    base = cargar()
    resultado = posiciones(base)
    # Verificar que retorne resultados (la tabla de posiciones)
    assert len(resultado) > 0
    # Verificar estructura (equipo, pj, g, e, p, gf, gc, dg, pts, faltantes)
    assert len(resultado[0]) == 10

def test_posiciones_calcula_estadisticas_y_partidos_faltantes(tmp_path):
    # CA-1: Ordenados por puntos, DG, GF, y CA-2: partidos pendientes entre paréntesis respecto al max jugados
    csv_path = tmp_path / "partidos.csv"
    csv_path.write_text(
        "fecha,local,visitante,goles_local,goles_visitante\n"
        "1,EquipoA,EquipoB,2,0\n"
        "1,EquipoC,EquipoD,1,1\n"
        "2,EquipoA,EquipoC,0,1\n"
    , encoding="utf-8")

    base = cargar(csv_path)
    resultado = posiciones(base)
    # EquipoC: 2 PJ, 4 pts, 0 faltantes
    # EquipoA: 2 PJ, 3 pts, 0 faltantes
    # EquipoD: 1 PJ, 1 pts, 1 faltante
    # EquipoB: 1 PJ, 0 pts, 1 faltante

    assert resultado[0][0] == "EquipoC"
    assert resultado[0][9] == 0
    assert resultado[3][0] == "EquipoB"
    assert resultado[3][9] == 1


