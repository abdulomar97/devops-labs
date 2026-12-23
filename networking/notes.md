# Networking Fundamentals - Learning Notes

## Network Fundamentals

- A network connects devices so they can communicate and exchange data.
- IP addresses identify devices on a network.
- Routers forward packets between networks.
- Switches connect devices within a local network.

## OSI and TCP/IP Models

The OSI model consists of seven layers:

1. Physical
2. Data Link
3. Network
4. Transport
5. Session
6. Presentation
7. Application

The TCP/IP model consists of four layers:

- Network Access
- Internet
- Transport
- Application

## TCP and UDP

- TCP provides reliable, connection-oriented communication.
- UDP provides connectionless communication without guaranteed delivery.

## IP Addressing

- IPv4 uses 32 bits.
- IPv6 uses 128 bits.
- Private IP addresses are used within private networks.
- Public IP addresses are globally routable.
- 127.0.0.1 is the IPv4 loopback address.

## DNS

DNS translates domain names into IP addresses.

Common DNS record types:

- A: Maps a domain to an IPv4 address.
- AAAA: Maps a domain to an IPv6 address.
- CNAME: Creates an alias for another domain name.
- MX: Identifies mail servers.
- TXT: Stores text-based information.
- TTL: Determines how long a DNS record can be cached.

## Routing

Routing determines the path packets take between networks.

- Static routing: Routes are configured manually.
- Dynamic routing: Routes are updated automatically.
- OSPF: Commonly used within an organisation.
- BGP: Used to exchange routing information between autonomous systems.

## Binary, Subnetting and CIDR

- Binary is a base-2 number system using 0 and 1.
- Subnetting divides a larger network into smaller networks.
- CIDR represents the network prefix using slash notation.

Example: 192.168.1.0/26

- Network bits: 26
- Host bits: 6
- Total IP addresses: 64
- Usable host addresses: 62
- Network address: 192.168.1.0
- Broadcast address: 192.168.1.63
- Usable range: 192.168.1.1 - 192.168.1.62

## Network Address Translation (NAT)

NAT translates IP addresses between networks, commonly allowing private devices to access the internet using public IP addresses.

- Static NAT: Fixed one-to-one mapping.
- Dynamic NAT: Uses a pool of available public IP addresses.
- PAT: Allows multiple devices to share one public IP address using port numbers.

## Firewalls and Common Ports

Firewalls control incoming and outgoing network traffic.

- SSH: Port 22
- DNS: Port 53
- HTTP: Port 80
- HTTPS: Port 443

## Network Troubleshooting

Common networking issues include:

- Loss of connectivity
- Slow network performance
- IP address conflicts
- DNS resolution failures

Troubleshooting process:

1. Observe the problem.
2. Check physical connections.
3. Verify network configurations.
4. Test connectivity.

## Networking Commands

- ping: Tests network reachability.
- traceroute: Displays the network path towards a destination.
- nslookup: Queries DNS records.
- dig: Provides detailed DNS information.

## Practical Application

I applied my networking knowledge by deploying an Nginx web server on AWS EC2, configuring security groups, connecting through SSH and mapping a custom domain to the server using Cloudflare DNS.

This project helped me understand how networking, Linux and cloud infrastructure work together in DevOps.

