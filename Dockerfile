FROM ubuntu:24.04

WORKDIR /telegrambotapi

RUN apt-get update \
    && apt-get -y upgrade \
    && apt-get -y install make git zlib1g-dev libssl-dev gperf cmake clang-18 libc++-18-dev libc++abi-18-dev \
    && rm -rf /var/lib/apt/lists/*

RUN git clone --recursive https://github.com/tdlib/telegram-bot-api.git \
    && cd telegram-bot-api \
    && rm -rf build \
    && mkdir build \
    && cd build \
    && CXXFLAGS="-stdlib=libc++" CC=/usr/bin/clang-18 CXX=/usr/bin/clang++-18 cmake -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX:PATH=.. .. \
    && cmake --build . --target install \
    && cd ../..

RUN ls -l telegram-bot-api/bin/telegram-bot-api*

CMD ["/telegrambotapi/telegram-bot-api/bin/telegram-bot-api"]
