# Dockerfile (dev-friendly)
FROM python:3.12-slim

WORKDIR /app

# instalar dependências
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# copiar o código
COPY src/ ./src

# porta e variáveis
ENV PORT=8080
EXPOSE 8080

# healthcheck simples (usa o endpoint /healthz)
HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
  CMD python -c "import urllib.request,sys; \
try: r=urllib.request.urlopen('http://localhost:8080/healthz'); sys.exit(0 if r.getcode()==200 else 1) \
except: sys.exit(1)"

# comando de execução (modo dev). Usa -u para logs não-buffered.
CMD ["python", "-u", "src/app.py"]