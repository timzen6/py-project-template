"""Smoke tests for the template package."""

from src.main import main


def test_main_runs_successfully() -> None:
    """The CLI entrypoint parses empty arguments and exits with code 0."""
    assert main([]) == 0
