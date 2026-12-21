# The Other End Of Yesterday - lobi + aktarma sunucusu (headless Godot 4.8). Oyun mantigi sunucuda calismaz, yalnizca oda listesi ve mesaj iletimi.
FROM debian:bookworm-slim
ARG GODOT_VERSION=4.8-stable
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates curl unzip libfontconfig1 libx11-6 libxcursor1 libxinerama1 libxrandr2 libxi6 libgl1 \
    && rm -rf /var/lib/apt/lists/*
RUN curl -fsSL -o /tmp/godot.zip "https://github.com/godotengine/godot/releases/download/${GODOT_VERSION}/Godot_v${GODOT_VERSION}_linux.x86_64.zip" \
    && unzip /tmp/godot.zip -d /opt && mv /opt/Godot_v${GODOT_VERSION}_linux.x86_64 /usr/local/bin/godot && chmod +x /usr/local/bin/godot && rm /tmp/godot.zip
WORKDIR /app
COPY Oyun_Projesi/project.godot Oyun_Projesi/main.tscn ./
COPY Oyun_Projesi/scripts ./scripts
COPY Oyun_Projesi/data ./data
ENV GAME_PORT=24680
EXPOSE 24680/udp
CMD ["godot", "--headless", "--path", "/app", "--", "--server"]
