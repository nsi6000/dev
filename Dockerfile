FROM debian:bookworm-slim

WORKDIR /home
EXPOSE 4040 8080 8081 8082 8083 8084
ENV PATH="${PATH}:/root/.local/bin"

# hadolint ignore=DL3008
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
# Compile the linux kernel.
        gcc \
        libc-dev \
        binutils \
        make \
        gdb \
#cppcheck <file>|<path>
        cppcheck \
#indent -kr|-linux <file>
        indent \
        openjdk-17-jdk \
        clang-format \
        maven \
        && rm -rf /var/lib/apt/lists/*

# Neovim
RUN curl -fsSL https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz \
        -o /tmp/nvim.tar.gz \
    && mkdir -p /opt/nvim \
    && tar -xzf /tmp/nvim.tar.gz --strip-components=1 -C /opt/nvim \
    && rm -f /tmp/nvim.tar.gz

COPY .bashrc /root/.bashrc
COPY init.lua /root/.config/nvim/init.lua

# uv
RUN curl -LsSf https://astral.sh/uv/install.sh -o /tmp/uv-install.sh \
    && sh /tmp/uv-install.sh \
    && rm -f /tmp/uv-install.sh
RUN for tool in ruff mkdocs pytest ty; do \
        uv tool install "$tool"; \
    done

# mkdocs
RUN uv tool install mkdocs \
   && mkdocs new notes \
   && mkdocs serve -f notes/mkdocs.yml --dev-addr '127.0.0.1:8080' &

ENTRYPOINT ["/bin/bash", "-c"]
CMD ["echo 'RIP PEANUT' && exec /bin/bash -i"]
