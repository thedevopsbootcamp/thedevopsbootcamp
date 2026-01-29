#!/bin/bash
while true; do
  curl -X POST http://localhost:8080/purchase -H "Content-Type: application/json" -d '{"product":"laptop"}'
  sleep 1
done
