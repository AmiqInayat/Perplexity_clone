from dotenv import load_dotenv
from pydantic_settings import BaseSettings, SettingsConfigDict

load_dotenv()

class Settings(BaseSettings):
    TAVILY_API_KEY: str = ""
    GEMINI_API_KEY: str = ""

    model_config = SettingsConfigDict(env_file='.env')

# Now you can create an instance of your settings
# settings = Settings()

# # And access your keys
# print(f"Tavily API Key: {settings.TAVILY_API_KEY}")
# print(f"Gemini API Key: {settings.GEMINI_API_KEY}")