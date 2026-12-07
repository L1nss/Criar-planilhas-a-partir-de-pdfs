from __future__ import annotations

import sys
from contextlib import redirect_stderr, redirect_stdout
from pathlib import Path

from naRegional import main


PASTA_PROGRAMA = Path(__file__).resolve().parent
PASTA_LOGS = PASTA_PROGRAMA / "logs"
ARQUIVO_LOG = PASTA_LOGS / "ultima_execucao.log"


def executar() -> int:
    PASTA_LOGS.mkdir(parents=True, exist_ok=True)
    sys.argv = [str(PASTA_PROGRAMA / "naRegional.py"), "--automatico"]
    with ARQUIVO_LOG.open("w", encoding="utf-8") as log:
        with redirect_stdout(log), redirect_stderr(log):
            return main()


if __name__ == "__main__":
    raise SystemExit(executar())
