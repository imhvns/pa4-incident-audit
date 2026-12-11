FROM python:3.12-slim
ARG SEED=15
LABEL org.bytown.seed=$SEED
LABEL org.bytown.course=NET2008
WORKDIR /app
COPY linkwatch.py server.py ./
COPY data/ ./data/
EXPOSE 8815
CMD ["python", "server.py"]
