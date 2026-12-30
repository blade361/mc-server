FROM debian:trixie-slim
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates curl libstdc++6 tzdata && rm -rf /var/lib/apt/lists/*
RUN curl -fsSL -o /usr/local/bin/mcpanel https://github.com/Revise0592/McPanel/releases/download/v1.3.0/mcpanel-linux-amd64 \
 && curl -fsSL -o /usr/local/bin/playitd https://github.com/playit-cloud/playit-agent/releases/download/v2.1.1/playit-linux-amd64 \
 && echo "87c9280aaa3eac1abe8b5bf85d41f6cd90129bc35ce33a188f1a4d77f745edb2  /usr/local/bin/mcpanel" | sha256sum -c - \
 && echo "b7ec3d5894257881b47b0955f67c5e23961338c934e5fdbbabfe44ad9330eb09  /usr/local/bin/playitd" | sha256sum -c - \
 && chmod 755 /usr/local/bin/mcpanel /usr/local/bin/playitd
COPY start.sh gamemodes.sh /usr/local/bin/
CMD ["sh","/usr/local/bin/start.sh"]
