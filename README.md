# web-service-app

Lightweight web service container for personal projects.

## Configuration

| Variable | Description | Default |
| --- | --- | --- |
| `PORT` | Listening port | `3000` |
| `APP_KEY` | Application key (required) | - |
| `ROUTE` | Service route path | `/api/v1/sync` |

## Run locally

```sh
docker build -t web-service-app .
docker run -e APP_KEY=<your-key> -p 3000:3000 web-service-app
```
