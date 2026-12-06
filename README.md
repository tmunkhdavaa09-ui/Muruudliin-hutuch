# FastAPI Project

## Ажиллуулах
```bash
python -m venv .venv
source .venv/bin/activate        # Windows: .venv\Scripts\activate
pip install -r requirements.txt
cp .env.example .env             # .env git-д орохгүй
uvicorn app.main:app --reload
```
Docs: http://127.0.0.1:8000/docs

## Тест
```bash
pytest
```

## Бүтэц
```
app/
  main.py            # FastAPI app
  core/config.py     # тохиргоо (.env)
  api/v1/            # router, endpoints
tests/
```
