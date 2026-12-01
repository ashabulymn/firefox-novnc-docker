# Firefox in Docker with GUI via noVNC
# Source: https://danielpepuho.medium.com/running-firefox-in-docker-yes-with-a-gui-and-novnc-8f5f9ca9dbdb
# Stack: Xvfb (virtual display) + Fluxbox (window manager) + x11vnc + noVNC + Firefox
# Runs on ARM64 (Dokploy LABS host) and x86_64 — alpine:edge is multi-arch.
FROM alpine:edge

RUN apk add --no-cache \
    faenza-icon-theme \
    firefox \
    fluxbox \
    xfce4 \
    xvfb \
    x11vnc \
    novnc \
    supervisor \
    bash \
    net-tools

# Install noVNC & websockify from source (replaces the distro /usr/share/novnc)
RUN apk add --no-cache git python3 py3-pip \
    && rm -rf /usr/share/novnc \
    && git clone https://github.com/novnc/noVNC.git /usr/share/novnc \
    && git clone https://github.com/novnc/websockify.git /usr/share/novnc/utils/websockify \
    && ln -sf /usr/share/novnc/vnc.html /usr/share/novnc/index.html

ENV DISPLAY=:1
ENV RESOLUTION=1920x1080x24

COPY supervisord.conf /etc/supervisord.conf
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

EXPOSE 5900 6080

ENTRYPOINT ["/entrypoint.sh"]
CMD ["supervisord", "-c", "/etc/supervisord.conf", "-n"]
