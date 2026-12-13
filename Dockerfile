FROM python:3.11-slim
RUN apt-get update \
 && apt-get install -y --no-install-recommends ffmpeg curl ca-certificates \
 && rm -rf /var/lib/apt/lists/*
RUN curl -L https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp -o /usr/local/bin/yt-dlp \
 && chmod +x /usr/local/bin/yt-dlp
WORKDIR /app
COPY app.py /app/app.py
COPY ui.zip /app/ui.zip
RUN python -c "import zipfile; zipfile.ZipFile('/app/ui.zip').extractall('/app/ui')" && rm /app/ui.zip
ENV NAZZEL_NO_BROWSER=1
EXPOSE 10000
CMD ["python", "app.py"]
