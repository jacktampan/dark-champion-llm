#!/bin/bash

# 1. Jalankan Ollama server di background
ollama serve &

# 2. Tunggu sampai server Ollama benar-benar aktif
echo "Menunggu Ollama server..."
until curl -s http://localhost:11434 > /dev/null; do
    sleep 2
done

echo "Ollama server aktif!"

# 3. Download model langsung dari Hugging Face
echo "Mengunduh model Dark Champion dari Hugging Face..."
ollama run hf.co/DavidAU/Llama-3.2-8X3B-MOE-Dark-Champion-Instruct-uncensored-abliterated-18.4B-GGUF:Q4_K_M

# Menjaga container tetap hidup
wait
