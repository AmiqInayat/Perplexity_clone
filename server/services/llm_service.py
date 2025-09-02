from google import genai
from config import Settings

settings = Settings()

class LLMService:
    def __init__(self):
        self.client = genai.Client(api_key=settings.GEMINI_API_KEY)
        self.model = "gemini-2.0-flash"

    def generate_response(self, query: str, search_results: list[dict]):

        context_text = "\n\n".join(
            f"Source {i+1} ({(r or {}).get('url', '')}):\n{str((r or {}).get('content', ''))}"
            for i, r in enumerate(search_results or [])
        )

        full_prompt = f"""
        Context from web search:
        {context_text}

        Query: {query}

        Please provide a comprehensive, detailed, well-cited accurate response using the above context. 
        Think and reason deeply. Ensure it answers the query the user is asking. Do not use your knowledge until it is absolutely necessary.
        """

        # response = self.client.models.generate_content(model=self.model, contents=full_prompt)
        response = self.client.models.generate_content_stream(model=self.model, contents=full_prompt)

        for chunk in response:
            # if getattr(chunk, "text", None):
                yield chunk.text
