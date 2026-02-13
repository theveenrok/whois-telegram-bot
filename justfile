VENV_DIR := ".venv"
BUILD_DIR := "build"
CACHE_DIR := ".cache"

default:
    just --list

venv:
    @uv venv {{ VENV_DIR }}

sync: venv
    @uv sync

git-hooks:
    @uv run prek install

setup: venv sync git-hooks

clean:
    @find -type d -name "dist" -exec rm -rf {} +
    @find -type d -name "{{ BUILD_DIR }}" -exec rm -rf {} +
    @find -type d -name "{{ CACHE_DIR }}" -exec rm -rf {} +
    @find -type d -name "__pycache__" -exec rm -rf {} +
    @find -type d -name "*.egg-info" -exec rm -rf {} +
    @find -type f -name ".coverage" -exec rm -rf {} +
    @find -type f -name "*,cover" -exec rm -rf {} +
    @find -type f -name "*~" -exec rm -rf {} +
    @find -type f -name "*.egg" -exec rm -rf {} +

deps-lock:
    @uv lock

deps-upgrade:
    @uv lock --upgrade

git-hooks-upgrade:
    @uv run prek auto-upgrade

fmt:
    @uv run --group="lint" ruff format --preview

lint:
    @uv run --group="lint" ty check
    @uv run --group="lint" ruff check --show-fixes --preview

test:
    @uv run --group=test pytest --cov

check: fmt lint test
