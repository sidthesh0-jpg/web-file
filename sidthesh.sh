#!/bin/bash

echo "===== WEBSITE CHECKER ====="

read -p "Enter website (google.com): " website

website=${website#https://}
website=${website#http://}

result=$(curl -L -s -o /dev/null \
-w "%{http_code} %{time_total}" \
--max-time 10 "https://$website")

code=$(echo "$result" | awk '{print $1}')
time=$(echo "$result" | awk '{print $2}')

if [ -n "$code" ] && [ "$code" != "000" ]; then
    echo "Website Status: ONLINE"
    echo "HTTP Response: $code"
    echo "Response Time: $time seconds"
else
    echo "Website Status: OFFLINE or unreachable"
fi
