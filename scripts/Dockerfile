FROM ubuntu:latest

RUN apt update && apt install curl git -y
RUN curl -fsSL https://install.qmk.fm | sh
RUN git config --global --add safe.directory '*'

COPY requirements.txt /tmp/requirements.txt

ENV PATH="/root/.local/bin:$PATH"
RUN uv tool install --with-requirements /tmp/requirements.txt --force qmk

ENTRYPOINT ["qmk"]