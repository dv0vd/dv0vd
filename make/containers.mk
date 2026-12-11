start-containers:
	- $(MAKE) configure-dns
	- $(MAKE) start-email
	- $(MAKE) start-open-webui
	- $(MAKE) start-db
	- $(MAKE) start-livekit-redis
	- $(MAKE) start-ntfy
	- $(MAKE) start-sip
	- $(MAKE) start-rustdesk
	- $(MAKE) start-coturn
	- $(MAKE) start-livekit
	- $(MAKE) start-matrix-rtc
	- $(MAKE) start-synapse
	- $(MAKE) start-pihole-main
# 	- $(MAKE) start-demo
	- $(MAKE) start-nginx

start-containers-proxy:
	- if [ "${PUBLIC_IP}" = "${PROXY_RU_IP}" ]; then \
		$(MAKE) configure-dns-ru; \
		$(MAKE) start-pihole-ru; \
		$(MAKE) start-xray-vless-reality-ru; \
	else \
		$(MAKE) configure-dns; \
		$(MAKE) start-pihole; \
		$(MAKE) start-xray-vless-reality; \
	fi
# 	- $(MAKE) start-doh-server
	- $(MAKE) start-nginx-proxy

start-containers-gateway:
	- $(MAKE) configure-dns-gateway
	- $(MAKE) start-pihole-gateway
	- $(MAKE) start-doh-server-gateway
	- $(MAKE) start-whitelist-bypass
# 	- $(MAKE) start-xray-vless-reality-gateway
	- $(MAKE) start-xray-vless-reality-whitelist-bypass
	- $(MAKE) start-nginx-gateway

stop-containers:
	- $(MAKE) stop-nginx
# 	- $(MAKE) stop-demo
	- $(MAKE) stop-synapse
	- $(MAKE) stop-matrix-rtc
	- $(MAKE) stop-livekit
	- $(MAKE) stop-coturn
	- $(MAKE) stop-rustdesk
	- $(MAKE) stop-sip
	- $(MAKE) stop-ntfy
	- $(MAKE) stop-livekit-redis
	- $(MAKE) stop-db
	- $(MAKE) stop-open-webui
	- $(MAKE) stop-email
	- $(MAKE) stop-pihole

stop-containers-gateway:
	- $(MAKE) stop-nginx
	- $(MAKE) stop-xray-vless-reality-whitelist-bypass
# 	- $(MAKE) stop-xray-vless-reality-gateway
	- $(MAKE) stop-whitelist-bypass
	- $(MAKE) stop-doh-server
	- $(MAKE) stop-pihole

stop-containers-proxy:
	- $(MAKE) stop-nginx
	- $(MAKE) stop-doh-server
	- $(MAKE) stop-xray-vless-reality
	- $(MAKE) stop-pihole