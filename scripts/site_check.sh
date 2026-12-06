#!/bin/bash
CODE=$(curl -s -o /dev/null -w "%{http_code}" http://localhost)

if [ "$CODE" -eq 200 ]; then
  echo "OK"
else
  echo "FAIL ($CODE)"
  exit 1
fi
