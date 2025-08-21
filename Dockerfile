FROM ubuntu:latest

WORKDIR /app

COPY mysite /app/

RUN apt-get update && apt-get install -y python3 python3-pip python3-venv

SHELL [ "/bin/bash","-c" ]
RUN python3 -m venv venv && \
source venv/bin/activate && \
pip install --no-cache-dir -r requirements.txt && \
echo "SECRET_KEY=123456" > .env &&\
echo "DEBUG=false" >> .env

EXPOSE 8000

CMD source venv/bin/activate && python3 manage.py runserver 0.0.0.0:8000
