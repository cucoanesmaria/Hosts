#!/bin/bash
verifica_ip() {
    local name=$1
    local ip=$2
    local dns=$3

    local addrs
    addrs=$(nslookup "$name" "$dns" 2>/dev/null | awk '/^Address:/ && $2 !~ /#/ {print $2}')

    if ! echo "$addrs" | grep -qxF "$ip"; then
        echo "Bogus IP for $name in /etc/hosts!"
    fi
}

dns=${1:-8.8.8.8}

cat /etc/hosts | while read ip name rest; do
    [[ -z $ip || $ip == \#* ]] && continue
    verifica_ip "$name" "$ip" "$dns"
done
