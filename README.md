# Soar bridge

A small command-line program that runs [Soar](https://github.com/getlantern/soar), a DNS tunnel, as a server or a client. [Nebula VPN](https://github.com/Parsabrg/nebula-vpn) uses it for its DNS tunnel on Android, Windows, Linux and servers.

It adds three things to Soar:

- **A fixed target.** The server connects to the one address you give it, whatever the client asks for. Someone who has the tunnel's public key cannot use the server as an open proxy.
- **A local port.** The client listens on this device and forwards each connection through the tunnel. With `-socks` it is a SOCKS5 proxy instead, for servers that allow it.
- **A new port for each DNS query**, so queries do not all come from the same one.

## Use

```
nebula-soar keygen
nebula-soar pubkey KEYFILE
nebula-soar server -zone t.example.org -key-file KEY -listen 127.0.0.1:5312 -target 127.0.0.1:8453
nebula-soar client -zone t.example.org -pubkey B64 -resolvers FILE -listen 127.0.0.1:PORT
```

## Download

Every [release](https://github.com/Parsabrg/soar-bridge/releases) has builds for Linux (amd64, arm64, armv7, 386) and Windows (amd64, 386), and their checksums in `SHA256SUMS`.

## Build

You need Go 1.26.11 or newer.

```
CGO_ENABLED=0 go build -trimpath -buildvcs=false -ldflags="-s -w -buildid=" -o nebula-soar .
```

The builds are reproducible: the same source and Go version give the same file. The workflow checks each one against `SHA256SUMS` before it publishes.

## License

GPL-3.0. Soar is Apache-2.0; its license is in `LICENSE-soar`.
