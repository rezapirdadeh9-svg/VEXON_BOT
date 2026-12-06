FROM python:3.10-slim
WORKDIR /app
COPY codebot.zip .
RUN apt-get update && apt-get install -y unzip
RUN unzip codebot.zip
WORKDIR /app/codebot
RUN pip install -r requirements.txt
CMD ["python", "bot.py"]
