#!/bin/bash

set -e

apt-get update
apt-get install -y curl python3-pip

pip3 install pytest==8.4.1 --break-system-packages 2>/dev/null || pip3 install pytest==8.4.1

cd /app

if [ ! -f app.py ]; then
    echo "Error: app.py not found in /app"
    echo "0" > /logs/verifier/rewards.txt
    exit 1
fi

python3 app.py &
SERVER_PID=$!

sleep 5

MAX_RETRIES=15
RETRY_COUNT=0
while [ $RETRY_COUNT -lt $MAX_RETRIES ]; do
    if curl -s http://localhost:5000/health > /dev/null 2>&1; then
        break
    fi
    RETRY_COUNT=$((RETRY_COUNT + 1))
    sleep 1
done

if [ $RETRY_COUNT -eq $MAX_RETRIES ]; then
    echo "Error: Server failed to start"
    kill $SERVER_PID 2>/dev/null || true
    echo "0" > /logs/verifier/rewards.txt
    exit 1
fi

python3 -m pytest /tests/test_state.py -v --tb=short 2>&1 | tee /logs/verifier/pytest.log

TEST_RESULT=${PIPESTATUS[0]}

kill $SERVER_PID 2>/dev/null || true

if [ $TEST_RESULT -eq 0 ]; then
    echo 1 > /logs/verifier/rewards.txt
else
    echo 0 > /logs/verifier/rewards.txt
fi

exit $TEST_RESULT
