.PHONY: test lint format install

test:
	uv run pytest

lint:
	uv lock --check
	uv run ruff format --check .
	uv run ruff check .
	uv run ty check src

format:
	uv run ruff format .
	uv run ruff check --fix .

install:
	uv tool install --editable .
