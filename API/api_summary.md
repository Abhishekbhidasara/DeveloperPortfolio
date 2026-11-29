# API Summary

## What is a REST API?
A REST API lets two programs talk over the internet using HTTP requests like GET and POST. A client asks for data at a URL and the server replies, usually with JSON. Each request is independent, so the server does not remember earlier requests.

## HTTP status codes observed
- **200 OK**: the request worked and the data was returned (my GitHub profile).
- **404 Not Found**: the requested thing does not exist (a username that isn't on GitHub).

## jq filter used
`jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'`

- `{ }` builds a new JSON object with only the fields I want.
- `name:.name` takes the `name` field and keeps the same label.
- `repos:.public_repos` takes `public_repos` and renames it `repos`.
- `followers:.followers` takes the follower count.
- `joined:.created_at` takes `created_at` and renames it `joined`.
