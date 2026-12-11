# /etc/resolv.conf has limit for 3 nameservers
configure-dns:
	- chattr -i /etc/resolv.conf
	- echo "nameserver ${PROXY_GATEWAY_IP}" > /etc/resolv.conf
	- echo "nameserver 1.1.1.1" >> /etc/resolv.conf
	- echo "nameserver 8.8.8.8" >> /etc/resolv.conf
	- echo "options timeout:1 attempts:1" >> /etc/resolv.conf
	- chattr +i /etc/resolv.conf

configure-dns-gateway:
	- chattr -i /etc/resolv.conf
	- echo "nameserver ${PROXY_GATEWAY_IP}" > /etc/resolv.conf
	- echo "nameserver ${PROXY_RU_IP}" >> /etc/resolv.conf
	- echo "nameserver 77.88.8.8" >> /etc/resolv.conf
	- echo "options timeout:1 attempts:1" >> /etc/resolv.conf
	- chattr +i /etc/resolv.conf

configure-dns-ru:
	- chattr -i /etc/resolv.conf
	- echo "nameserver ${PROXY_RU_IP}" >> /etc/resolv.conf
	- echo "nameserver ${PROXY_GATEWAY_IP}" > /etc/resolv.conf
	- echo "nameserver 77.88.8.8" >> /etc/resolv.conf
	- echo "options timeout:1 attempts:1" >> /etc/resolv.conf
	- chattr +i /etc/resolv.conf