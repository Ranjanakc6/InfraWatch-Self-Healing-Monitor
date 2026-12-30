FROM ubuntu:24.04
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y nginx procps curl && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY infrawatch.sh .
RUN chmod +x infrawatch.sh
EXPOSE 80
CMD ["bash", "-c", "service nginx start && while true; do ./infrawatch.sh; sleep 15; done"]
