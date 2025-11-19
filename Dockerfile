# Use a slim Python image
FROM python:3.11-slim

# Prevent interactive prompts during apt installs
ENV DEBIAN_FRONTEND=noninteractive

# Install system deps, including ffmpeg and ffprobe
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        ffmpeg \
        git \
    && rm -rf /var/lib/apt/lists/*

# Set workdir
WORKDIR /app

# Copy dependency list and install Python packages
COPY requirements.txt /app/requirements.txt
RUN pip install --no-cache-dir -r requirements.txt

# Copy the rest of the app
COPY . /app

# Environment variables for LLM (you can override when running)
# Example defaults; override with -e when running the container
ENV OPENAI_BASE_URL="https://api.groq.com/openai/v1"
ENV LLM_MODEL="llama-3.1-8b-instant"
# Do NOT hardcode your API key here, pass it at runtime!
# ENV OPENAI_API_KEY=""

# Expose Streamlit port
EXPOSE 8501

# Run Streamlit app
CMD ["streamlit", "run", "streamlit_app.py", "--server.port=8501", "--server.address=0.0.0.0"]
