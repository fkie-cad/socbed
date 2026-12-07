#!/usr/bin/env bash

echo "4,ACCEPT,FORWARDFW,ON,std_net_src,ALL,tgt_addr,172.17.0.2/32,,TCP,,,ON,,,cust_srv,SMTP,Port Forwarding for SMTP to Mailserver,ON,,,,,,,,,00:00,00:00,ON,Default IP,25,dnat,,,,,second" >> /var/ipfire/firewall/config
echo "3,ACCEPT,FORWARDFW,ON,std_net_src,ORANGE,std_net_tgt,GREEN,,TCP,,,ON,,,cust_srv,Wazuh Registration,Allow Wazuh Registration,,,,,,,,,,00:00,00:00,,AUTO,,dnat,,,,,second" >> /var/ipfire/firewall/config
echo "2,ACCEPT,FORWARDFW,ON,std_net_src,ORANGE,std_net_tgt,GREEN,,TCP,,,ON,,,cust_srv,Wazuh Communication,Allow Wazuh Communication,,,,,,,,,,00:00,00:00,,AUTO,,dnat,,,,,second" >> /var/ipfire/firewall/config
echo "1,ACCEPT,FORWARDFW,ON,std_net_src,ORANGE,std_net_tgt,GREEN,,TCP,,,ON,,,cust_srv,syslog (tcp),Allow syslog TCP on port 514 from ORANGE to GREEN,,,,,,,,,,00:00,00:00,,AUTO,,dnat,,,,,second" >> /var/ipfire/firewall/config
echo "6,ACCEPT,FORWARDFW,ON,std_net_src,ALL,tgt_addr,172.17.0.2/32,,TCP,,,ON,,,cust_srv,HTTP,Port Forwarding for HTTP to Webserver,ON,,,,,,,,,00:00,00:00,ON,Default IP,80,dnat,,,,,second" >> /var/ipfire/firewall/config
echo "5,ACCEPT,FORWARDFW,ON,std_net_src,ALL,tgt_addr,172.17.0.2/32,,TCP,,,ON,,,cust_srv,Submission (TCP),Port Forwarding for SMTP to Mailserver,ON,,,,,,,,,00:00,00:00,ON,Default IP,587,dnat,,,,,second" >> /var/ipfire/firewall/config

sed -i '8iiptables -I INPUT -p tcp --dport 222 -j ACCEPT' /etc/sysconfig/firewall.local
sed -i '9iiptables -I INPUT -p tcp --dport 444 -j ACCEPT' /etc/sysconfig/firewall.local

echo "3,172.18.0.1,,enabled," > /var/ipfire/dns/servers
echo "USP_ISP_NAMESERVERS=off" > /var/ipfire/dns/settings
echo "QNAME_MIN=standard" >> /var/ipfire/dns/settings
echo "PROTO=UDP" >> /var/ipfire/dns/settings
echo "ENABLE_SAFE_SEARCH=off" >> /var/ipfire/dns/settings

# Trust the root KSK-2024, which signs the root zone since October 2026
echo ". IN DS 20326 8 2 E06D44B80B8F1D39A95C0B0D7C65D08458E880409BBC683457104237C7F8EC8D" > /var/lib/unbound/root.key
echo ". IN DS 38696 8 2 683D2D0ACB8C9B712A1948B27F741219298D0A450D612C483AF444A4C0FB2B16" >> /var/lib/unbound/root.key

/etc/init.d/unbound restart

pakfire update
pakfire install python3-setuptools -y
