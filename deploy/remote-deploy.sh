#!/bin/bash
# Runs ON the AWS server (sent over SSH by the Jenkins deploy pipeline).
set -e
cd /home/ubuntu

echo "==> Pulling latest images from Docker Hub"
docker compose pull

echo "==> Starting containers"
docker compose up -d

echo "==> Waiting for the backend to start"
for i in $(seq 1 30); do
  if curl -s localhost:5000 >/dev/null; then break; fi
  sleep 10
done
sleep 5

# Add the demo accounts only the first time (empty database)
COUNT=$(docker compose exec -T db mysql -uroot -prootpassword attendance_db -N -e "SELECT COUNT(*) FROM Employees" 2>/dev/null < /dev/null || echo 0)
if [ "$COUNT" = "0" ]; then
  echo "==> Adding demo login accounts"
  docker compose exec -T backend node - < seed.js | docker compose exec -T db mysql -uroot -prootpassword attendance_db
fi

docker compose ps
