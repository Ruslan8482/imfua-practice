#!/usr/bin/env bash
set -e
# Doom/Freedoom - GUI/X11 needed for display; in headless WSL we capture container run attempt/logs.
docker rm -f doom 2>/dev/null || true
# try a common image
(docker run --name doom -d -p 6080:6080 jess/doom || docker run --name doom -d --rm -p 6080:6080 jess/freedoom || true) 
sleep 5
docker ps -a --filter name=doom || true
docker logs --tail 40 doom || true
docker rm -f doom || true
echo "---"
echo "NOTE: GUI display not available in headless WSL; container/image attempt logged above."
