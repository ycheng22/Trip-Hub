FROM python:3.12-slim

WORKDIR /app

# Copy project definition, readme, and source
COPY pyproject.toml README.md ./
COPY app ./app

# Install package and dependencies
RUN pip install --no-cache-dir .

# Run uvicorn with dynamic PORT support
CMD ["sh", "-c", "uvicorn app.main:app --host 0.0.0.0 --port ${PORT:-8000}"]
