#!/bin/sh
# Route the Artifactory hosts through the vpnlbc tunnel (Viscosity), which only reaches them from
# the office egress IP. Their AWS ELB IPs change, so static `route` lines in the Viscosity config go stale.
set -eu

hosts='artifactory.mpi-internal.com containers.mpi-internal.com'

# shortcut: finds vpnlbc by its 192.168.224.0/22 tunnel subnet, update it if the VPN subnet changes.
iface=$(/sbin/ifconfig | /usr/bin/awk '
    /^[a-z]/ { name = $1; sub(":", "", name) }
    name ~ /^utun/ && $1 == "inet" && $2 ~ /^192\.168\.22[4-7]\./ { print name; exit }')
[ -n "$iface" ] || exit 0

gateway=$(/usr/sbin/netstat -rn -f inet | /usr/bin/awk -v iface="$iface" '
    $NF == iface && $2 ~ /^192\.168\.22[4-7]\./ { print $2; exit }')
[ -n "$gateway" ] || exit 0

for host in $hosts; do
    for ip in $(/usr/bin/dig +short A "$host" | /usr/bin/grep -E '^[0-9.]+$'); do
        current=$(/sbin/route -n get "$ip" 2>/dev/null | /usr/bin/awk '/interface:/ { print $2 }')
        [ "$current" = "$iface" ] && continue
        # The tunnel removes its routes when it goes down. Stale IPs keep a harmless /32 until then.
        /sbin/route -n add -host "$ip" "$gateway" >/dev/null 2>&1 ||
            /sbin/route -n change -host "$ip" "$gateway" >/dev/null
        echo "$(/bin/date '+%F %T') $host $ip -> $iface via $gateway"
    done
done
