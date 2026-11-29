PYTHON = .venv/bin/python
RUFF   = .venv/bin/ruff
PYTEST = .venv/bin/pytest

.PHONY: install lint test run

install:
	uv sync --extra dev

lint:
	$(RUFF) format .
	$(RUFF) check .

test:
	$(PYTEST) tests -vvv

run:
	$(PYTHON) main.py
