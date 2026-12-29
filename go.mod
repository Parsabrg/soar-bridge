// The module keeps its first path for now: it is part of the binaries, and
// changing it would change every checksum. It moves with the next version.
module github.com/Parsabrg/vpn/services/soar-bridge

go 1.26.11

require github.com/getlantern/soar v0.2.6

require (
	golang.org/x/crypto v0.52.0 // indirect
	golang.org/x/sys v0.45.0 // indirect
)
