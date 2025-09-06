@echo off

echo Stopping existing services...
docker-compose -f docker-compose.root.yml down

echo Removing and recreating shared network...
docker network rm ssi_shared_network 2>nul
docker network create ssi_shared_network

echo Starting all services...
docker-compose -f docker-compose.root.yml --profile cpu up -d

echo Done!
