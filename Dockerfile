FROM debian:latest

WORKDIR /home
EXPOSE 4040 8080 8081 8082 8083 8084

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        ca-certificates \
        bash \
        vim \
        curl \
        wget \
        git \
        fzf \
        gnupg \
        jq \
        libxml2-utils \
        gcc \ #compile linux kernel.
        libc-dev \ #required to compile with GCC.
        binutils \ #compile linux kernel.
        make \ #compile linux kernel.
        gdb \ 
        cppcheck \ #cppcheck <file>|<path>
        indent \ #indent -kr|-linux <file>
        openjdk-17-jdk \
        clang-format \
        maven

# Neovim
RUN curl -fsSL https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz \
        -o /tmp/nvim.tar.gz \
    && mkdir -p /opt/nvim \
    && tar -xzf /tmp/nvim.tar.gz --strip-components=1 -C /opt/nvim \
    && rm -f /tmp/nvim.tar.gz

#COPY init.lua /root/.config/nvim/init.lua
CMD ["echo", "RIP PEANUT"]

