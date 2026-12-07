.PHONY: install run test lint format health clean

install:
	python3 -m venv .venv
	.venv/bin/pip install --upgrade pip
	.venv/bin/pip install -r requirements-dev.txt

run:
	.venv/bin/python -m app.main

test:
	.venv/bin/pytest -v

lint:
	.venv/bin/flake8 .
	.venv/bin/black --check .

format:
	.venv/bin/black .

health:
	./scripts/healthcheck.sh

clean:
	find . -type d -name __pycache__ -prune -exec rm -rf {} +
	rm -rf .pytest_cache
