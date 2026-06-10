#!/bin/bash
# Doble clic para abrir BluLandia
cd "$(dirname "$0")"
PORT=4322
# arranca el servidor si no está ya en marcha
if ! curl -s -o /dev/null "http://localhost:$PORT/"; then
  python3 -m http.server $PORT >/tmp/bloquitos.log 2>&1 &
  sleep 1
fi
IP=$(ipconfig getifaddr en0 2>/dev/null || ipconfig getifaddr en1 2>/dev/null)
echo "============================================"
echo "  BLULANDIA está abierto"
echo "  En este ordenador:  http://localhost:$PORT"
echo "  En la tablet (WiFi): http://$IP:$PORT"
echo "  (deja esta ventana abierta mientras jugáis)"
echo "============================================"
open "http://localhost:$PORT"
# mantener vivo
wait
