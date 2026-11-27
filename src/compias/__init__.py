"""CompiAs: un Python simplificado que se traduce a ensamblador de PIC18 (PIC18F4550)."""
from .compiler import Aviso, ErrorCompilador, compilar

__version__ = "0.1.0"
__all__ = ["compilar", "ErrorCompilador", "Aviso", "__version__"]
