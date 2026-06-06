FROM ollama/ollama:latest

# Instal curl untuk pengecekan status server
RUN apt-get update && apt-get install -y curl && rm -rf /var/lib/apt/lists/*

# Salin script startup ke dalam container
COPY start.sh /start.sh
RUN chmod +x /start.sh

# Port standar Ollama API
EXPOSE 11434

# Eksekusi script saat container dinyalakan
ENTRYPOINT ["/bin/bash", "/start.sh"]
