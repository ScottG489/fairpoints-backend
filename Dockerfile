FROM eclipse-temurin:17@sha256:78036a6fbab65d4ec169ffc1f410f377be309e548e8fbda9152823fdac73955e

RUN mkdir /opt/app
COPY build/install/service/ /opt/app
COPY config.yml /opt/app/config.yml
CMD ["/opt/app/bin/start-server", "server", "/opt/app/config.yml"]
