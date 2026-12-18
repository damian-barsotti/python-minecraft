ARG PYTHON_TAG=3.9-bookworm

FROM python:${PYTHON_TAG}

MAINTAINER Damian Barsotti <damian.barsotti@unc.edu.ar>

# install mcpi
RUN pip install "mcpi==1.2.1"

ARG DEBIAN_FRONTEND=noninteractive

RUN apt-get update -q &&\
    apt-get install -yq socat

# install code-server (VS Code in a web browser)
ARG CODE_SERVER_VERSION=4.151.0

RUN ARCH=$(dpkg --print-architecture) &&\
    wget -qO /tmp/code-server.deb \
      https://github.com/coder/code-server/releases/download/v${CODE_SERVER_VERSION}/code-server_${CODE_SERVER_VERSION}_${ARCH}.deb &&\
    apt-get install -yq /tmp/code-server.deb &&\
    rm /tmp/code-server.deb

# start socat and code-server
COPY mc-python-start /usr/local/bin/
