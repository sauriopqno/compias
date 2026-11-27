"""La version vive en un solo lugar y el workflow de publicacion depende de su formato."""
import pathlib
import re

import compias

RAIZ = pathlib.Path(__file__).resolve().parents[1]


def test_formato_de_la_version():
    assert re.fullmatch(r"\d+\.\d+\.\d+", compias.__version__), compias.__version__


def test_pyproject_toma_la_version_de_init_y_no_la_repite():
    texto = (RAIZ / "pyproject.toml").read_text(encoding="utf-8")
    assert 'dynamic = ["version"]' in texto
    assert not re.search(r'^version\s*=\s*"', texto, re.M), "la version no debe escribirse tambien en pyproject.toml"


def test_el_workflow_lee_la_version_del_mismo_archivo():
    """El workflow extrae __version__ con una expresion regular: debe seguir encontrandola."""
    codigo = (RAIZ / "src" / "compias" / "__init__.py").read_text(encoding="utf-8")
    assert re.search(r'__version__ = "([^"]+)"', codigo).group(1) == compias.__version__
