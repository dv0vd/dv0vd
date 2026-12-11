podman-cleanup:
	podman system reset -f

# --interface-name >= Debian 13
podman-create-network:
	podman network create --subnet 10.0.3.0/24 --ipv6 --interface-name podman-main podman_network
	podman network create --subnet 10.0.2.0/24 --disable-dns --interface-name podman-phl pihole_network


# --interface-name >= Debian 13
podman-create-network-proxy:
	podman network create --subnet 10.0.3.0/24 --ipv6 --disable-dns --interface-name podman-main podman_network

# --interface-name >= Debian 13
podman-create-network-gateway:
	podman network create --subnet 10.0.3.0/24 --ipv6 --disable-dns --interface-name podman-main podman_network
	podman network create --subnet 10.0.1.0/24 --disable-dns --interface-name podman-wlb whitelist_bypass_network

podman-info:
	podman ps -w 1

podman-stats:
	podman stats -i 1

podman-resources:
	systemctl status podman-group.slice
