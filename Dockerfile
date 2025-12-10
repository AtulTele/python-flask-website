FROM python:3.9-alpine

WORKDIR /app

COPY . /app

RUN apk add --no-cache gcc musl-dev python3-dev libffi-dev openssl-dev

RUN pip install --upgrade pip
RUN pip install -r requirements.txt

CMD ["python", "main.py"]
