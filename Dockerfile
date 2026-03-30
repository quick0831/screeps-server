FROM node:25.8.2-alpine
RUN apk --no-cache add curl bash git build-base libffi-dev openssl-dev bzip2-dev zlib-dev xz-dev readline-dev sqlite-dev tk-dev zstd-dev
WORKDIR /root
RUN curl -fsSL https://pyenv.run | bash
ENV CFLAGS=" -std=c17"
ENV PYENV_ROOT=/root/.pyenv
ENV PATH=$PYENV_ROOT/shims:$PYENV_ROOT/bin:$PATH
RUN pyenv install 2.7.18; pyenv global 2.7.18
RUN npm install screeps@ptr
ENTRYPOINT ["bash"]
