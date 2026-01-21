# Simple form with Flask

Run app in dev environment
```[bash]
# Install Python with Pyenv
pyenv install -s $(cat .python-version)

# Create virtual environment
python -m venv venv

# Install dependencies
pip install -r requirements.txt

# Run app
python app.py
```


Deploy manual
```[bash]

# Crea .env.prod y modifica (opcional)
cp .env.example .env.prod

# Para un servidor con 2 núcleos son 5 workers (núcleos * 2 + 1 = workers)
gunicorn --workers 5 --bind 0.0.0.0:8000 app:app
```

Deploy Docker
```[bash]

# Crea .env.prod y modifica (opcional)
cp .env.example .env.prod

# Construye imagen
docker build -t form-flask .

# Crea el contenedor a partir de la imagen
docker run -p 8000:8000 -e FLASK_SECRET="ClaveSuperSecreta2026" form-flask
```