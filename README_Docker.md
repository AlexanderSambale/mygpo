# README Docker

```bash
make dev-config
docker compose up -d
docker compose exec web bash
envdir envs/dev python manage.py migrate
envdir envs/dev python manage.py createsuperuser
```
