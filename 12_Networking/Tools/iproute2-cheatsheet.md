# iproute2 Cheat Sheet

```
ip addr show dev eth0          # List addresses
ip link set eth0 up             # Bring interface up
ip route show table main        # Inspect routes
ip -s link show eth0            # Counters per interface
ip neigh flush dev eth0         # Clear ARP cache
ss -tni                         # Active TCP sockets with diagnostics
```

Tips:
- Prefer `ip` over legacy `ifconfig`/`route`.
- Capture before/after snapshots when debugging.
- Combine with `tc` for traffic shaping; document filters in change tickets.
