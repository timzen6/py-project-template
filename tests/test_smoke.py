"""Smoke tests for the template package."""

from src.app.logic.startpage import get_startpage_content
from src.main import main


def test_main_runs_successfully() -> None:
    """The CLI entrypoint parses empty arguments and exits with code 0."""
    assert main([]) == 0


def test_startpage_logic_returns_content() -> None:
    """The start page logic returns a title and a status line."""
    content = get_startpage_content()
    assert content["title"]
    assert "Status" in content["status"]
