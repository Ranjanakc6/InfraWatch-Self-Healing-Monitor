From ubuntu:24.04
RUN apt-get update && apt-get install -y nginx procps
WORKDIR /app
COPY infrawatch.sh .
RUN chmod +x infrawatch.sh
CMD [" ./infrawatch.sh"]
