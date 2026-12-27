FROM node:latest
FROM python:3.12-slim AS build
FROM ubuntu
ENV DB_PASSWORD=supersecret123
ENV NODE_ENV=production
ADD https://get.acme.io/tool.tar.gz /opt/
RUN curl -fsSL https://get.acme.sh | sh
USER root
FROM build AS production
# RUN curl -fsSL https://get.acme.sh | sh
ADD --chown=app:app https://get.acme.io/tool.tar.gz /opt/
ADD --checksum=sha256:24454f830cdb571e2c4ad15481119c43b3cafd48dd869a9b2945d1036d1dc68d https://get.acme.io/ok.tar.gz /opt/
FROM localhost:5000/app
FROM registry.example.com:5000/team/base:1.0
ENV SMTP_PASS=mailrelay2024
USER root # for apt
ADD ["https://get.acme.io/tool.tar.gz", "/opt/"]
ADD ["vendor/tool.tar.gz", "/opt/"]
ADD --checksum=sha256:24454f830cdb571e2c4ad15481119c43b3cafd48dd869a9b2945d1036d1dc68d ["https://get.acme.io/ok.tar.gz", "/opt/"]
ADD ["vendor/local.tar.gz", "https://get.acme.io/mixed.tar.gz", "/opt/"]
ADD --checksum=sha256:24454f830cdb571e2c4ad15481119c43b3cafd48dd869a9b2945d1036d1dc68d ["vendor/local.tar.gz", "https://get.acme.io/ok-mixed.tar.gz", "/opt/"]
ADD ["vendor/local.tar.gz", "https://get.acme.io/destination.tar.gz"]

  ADD https://get.acme.io/indented.tar.gz /opt/
  ADD --checksum=sha256:24454f830cdb571e2c4ad15481119c43b3cafd48dd869a9b2945d1036d1dc68d https://get.acme.io/indented.tar.gz /opt/
RUN yarn global \
    add https://get.acme.io/pkg.tgz /tmp
RUN printf '%s\n' \
    ADD https://get.acme.io/printed.tar.gz /tmp
# a comment line ending in a backslash continues nothing \
  ADD https://get.acme.io/after-comment.tar.gz /opt/
RUN echo \\
  ADD https://get.acme.io/after-double.tar.gz /opt/
RUN printf '%s\n' \
# a comment inside the continuation
    ADD https://get.acme.io/printed-after-comment.tar.gz /tmp
RUN echo \ 
  ADD https://get.acme.io/after-nbsp.tar.gz /opt/
RUN printf '%s\n' \
 
    ADD https://get.acme.io/printed-after-blank.tar.gz /tmp
