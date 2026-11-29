
import json
from pathlib import Path
from urllib.request import Request, urlopen
from urllib.error import HTTPError, URLError

# Public API endpoint
API_URL = "https://jsonplaceholder.typicode.com/posts/1"


def fetch_post():
    print("================================")
    print("       PYTHON API CLIENT")
    print("================================")

    request = Request(
        API_URL,
        headers={"User-Agent": "DeveloperPortfolio/1.0"}
    )

    try:
        # Send HTTP GET request
        with urlopen(request, timeout=15) as response:
            data = json.loads(response.read().decode("utf-8"))

        # Save JSON response in API directory
        output_file = Path(__file__).resolve().parent / "api_response.json"

        with output_file.open("w", encoding="utf-8") as file:
            json.dump(data, file, indent=4)

        print("\nAPI request successful!")
        print("Status: 200 OK")
        print(f"Post ID: {data.get('id')}")
        print(f"User ID: {data.get('userId')}")
        print(f"Title: {data.get('title')}")
        print(f"\nJSON saved to: {output_file.name}")

    except HTTPError as error:
        print(f"HTTP Error: {error.code}")

    except URLError as error:
        print(f"Connection Error: {error.reason}")

    except (json.JSONDecodeError, OSError) as error:
        print(f"Data or file error: {error}")


if __name__ == "__main__":
    fetch_post()
