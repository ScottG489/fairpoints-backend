FROM eclipse-temurin:17@sha256:1d0ac6d98a063ae0e3971141faa815077dbf7a76aff7759fd1123d7256307ca9

RUN mkdir /opt/app
COPY build/install/service/ /opt/app
COPY config.yml /opt/app/config.yml
CMD ["/opt/app/bin/start-server", "server", "/opt/app/config.yml"]
