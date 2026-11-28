FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /code

# Pasang dependensi terlebih dahulu.
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Salin kode backend.
COPY . .

EXPOSE 8000

CMD ["sh", "start.sh"]
