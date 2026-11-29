
# Q3 - API Integration Using Python

## Objective
To understand API communication, HTTP requests,
JSON responses, and Python API integration.

## API Used
JSONPlaceholder - Public REST API

API Endpoint:
https://jsonplaceholder.typicode.com/posts/1

HTTP Method: GET

## Project Files

- fetch_post.py: Python program that sends an HTTP
  GET request and retrieves API data.
- api_response.json: Stores the response received
  from the API.
  
## Libraries Used

| Library | Purpose |
|---|---|
| json | Processes JSON data |
| urllib.request | Sends HTTP requests |
| urllib.error | Handles HTTP and URL errors |
| pathlib | Handles file paths |

All libraries used in this project are included
with Python's standard library.

## Execution

Run the program from the repository root:

```bash
python3 API/fetch_post.py
```

## API Response

The API returns a JSON object containing:

- userId
- id
- title
- body

The response is saved automatically in
`api_response.json`.

## Error Handling

The Python program handles:
- HTTP errors
- Connection errors
- JSON decoding errors
- File errors

## Learning Outcomes

- Understood REST API communication.
- Learned how HTTP GET requests work.
- Retrieved external data using Python.
- Processed JSON responses.
- Saved API data into a local JSON file.
- Practiced exception handling.
