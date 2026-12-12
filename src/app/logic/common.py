"""Shared building blocks for the app logic layer.

Logic modules prepare data for the views; they never call Streamlit.
Settings come from the environment / ``.env`` (see ``.env.example``).
"""

from pydantic_settings import BaseSettings, SettingsConfigDict

APP_NAME = "py-project-template"


class AppSettings(BaseSettings):
    """Application settings loaded from the environment."""

    model_config = SettingsConfigDict(env_file=".env", extra="ignore")

    app_env: str = "dev"
    log_level: str = "INFO"


def load_settings() -> AppSettings:
    """Load the application settings."""
    return AppSettings()
