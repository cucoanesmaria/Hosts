#!/bin/bash
cat /etc/hosts | while read ip name rest; do
    addrs=$(nslookup "$name" 2>/dev/null | awk '/^Address:/ && $2 !~ /#/ {print $2}')

    if ! echo "$addrs" | grep -qxF "$ip"; then
        echo "Bogus IP for $name in /etc/hosts!"
    fi
done
