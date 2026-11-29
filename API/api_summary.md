# API Interaction Summary

## 1. What is a REST API?

A REST API allows different software applications to communicate over HTTP using methods such as GET, POST, PUT, and DELETE. It commonly exchanges data in JSON format.

## 2. HTTP Status Codes

- **200 OK:** The request was successful and the server returned the requested data.
- **404 Not Found:** The requested resource could not be found on the server.

## 3. API Endpoints Used

### GitHub REST API
Endpoint: https://api.github.com/users/abhinesh076-star

This endpoint retrieves public profile information such as the account name, public repositories, followers, and account creation date.

### JSONPlaceholder API
Endpoint: https://jsonplaceholder.typicode.com/posts

This endpoint provides sample post data in JSON format. The response contains 100 sample posts.

## 4. Understanding jq

`jq` is a command-line JSON processor used to extract and filter information from JSON files.

Example command:

    cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'

This command extracts selected fields from the GitHub profile JSON response.

To count JSONPlaceholder posts:

    cat API/sample_posts.json | jq 'length'

The command returns the number of elements in the JSON array.
