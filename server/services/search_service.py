from config import Settings
from tavily import TavilyClient
import trafilatura

# settings = Settings(TAVILY_API_KEY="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",GEMINI_API_KEY="AIzaSyD7_63I2UgLfquFYLVk_ISJSHdIWQJY7Ss")
settings = Settings()
tavily_client = TavilyClient(api_key=settings.TAVILY_API_KEY)


class SearchService:
    def web_search(self, query: str):
        try:
            results =[]
            response = tavily_client.search(query=query, max_results=3)
            search_results= response.get("results", [])
            for result in search_results:
                downloaded =trafilatura.fetch_url(result.get("url"))
                content= trafilatura.extract(downloaded, include_comments=False, include_tables=False)
                results.append(
                    {
                        "title": result.get("title",""),
                        "url": result.get("url",""),
                        "content": content or "",
                    }
                )
            return results
        except Exception as e:
            print(e)