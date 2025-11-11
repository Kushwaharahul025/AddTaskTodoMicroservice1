# Use Ubuntu 22.04 (supported by Microsoft SQL ODBC)
FROM ubuntu:22.04

WORKDIR /app

# Install Python and ODBC driver
RUN apt-get update && \
    apt-get install -y curl gnupg2 software-properties-common unixodbc unixodbc-dev apt-transport-https && \
    add-apt-repository ppa:deadsnakes/ppa -y && \
    apt-get update && \
    apt-get install -y python3.9 python3.9-distutils python3.9-venv && \
    curl -sS https://bootstrap.pypa.io/get-pip.py | python3.9 && \
    curl -fsSL https://packages.microsoft.com/keys/microsoft.asc | gpg --dearmor -o /usr/share/keyrings/microsoft.gpg && \
    echo "deb [arch=amd64 signed-by=/usr/share/keyrings/microsoft.gpg] https://packages.microsoft.com/ubuntu/22.04/prod jammy main" > /etc/apt/sources.list.d/mssql-release.list && \
    apt-get update && ACCEPT_EULA=Y apt-get install -y msodbcsql17 && \
    rm -rf /var/lib/apt/lists/*

COPY . .

RUN python3.9 -m pip install --no-cache-dir -r requirements.txt

EXPOSE 8000

CMD ["python3.9", "-m", "uvicorn", "app:app", "--host", "0.0.0.0", "--port", "8000"]
