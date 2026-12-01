# Firefox in Docker (GUI + noVNC)

Firefox berjalan di dalam container Docker dengan desktop virtual,
bisa dibuka dari browser biasa lewat noVNC.

Artikel asal: https://danielpepuho.medium.com/running-firefox-in-docker-yes-with-a-gui-and-novnc-8f5f9ca9dbdb

## Cara kerja

- `Xvfb` — virtual display `:1` (1920x1080)
- `Fluxbox` — window manager ringan
- `x11vnc` — server VNC di port 5900
- `noVNC` — jembatan WebSocket, UI web di port 6080
- `Firefox` — jalan di dalam display virtual itu
- Semua proses diawasi `supervisord`

## Jalankan lokal

```sh
docker compose up --build -d
```

- noVNC web: http://localhost:6080
- VNC client: `localhost:5901`
- Password VNC default: `dummypass` (sama seperti artikel)

## Deploy Dokploy

Service Compose di proyek LABS, domain `firefox.masyamin.biz.id`
mengarah ke port **6080**. Password VNC diatur lewat environment
`VNC_PASSWORD` di Dokploy (maks 8 karakter, VNC hanya memakai 8
karakter pertama). Bila tidak diatur, fallback-nya `dummypass`.

## Perbedaan dari artikel

- `supervisord.conf`: baris `pidfile` / `childlogdir` di artikel
  tertulis menyatu dalam satu baris — diperbaiki jadi dua baris.
- Password VNC tidak lagi di-hardcode saat build (`ARG VNC_PASS`),
  tapi dibaca dari env `VNC_PASSWORD` saat container start
  (`entrypoint.sh`), supaya tidak tersimpan di image/repo.
- `docker-compose.yml`: indentasi `healthcheck` diperbaiki.
