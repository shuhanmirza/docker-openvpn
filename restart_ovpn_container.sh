#!/bin/bash
#adhoc solution

OVPN_DATA=ovpn-data-odin
docker run --restart unless-stopped --stop-timeout 300 -v $OVPN_DATA:/etc/openvpn -d -p 1194:1194/udp --name ovpn-probaaho --privileged --cap-add=NET_ADMIN --sysctl net.ipv6.conf.all.disable_ipv6=0 --sysctl net.ipv6.conf.default.forwarding=1 --sysctl net.ipv6.conf.all.forwarding=1 kylemanna/openvpn
