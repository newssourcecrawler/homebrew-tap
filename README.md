# bea-n

bea-n is a local CLI for forming small case reports from path, message, and device failure evidence.

It is built for noisy developer environments where logs mention Kafka, MQTT, HTTP, DNS, TLS, Bluetooth, IoT devices, or generic path failures.

bea-n reads pasted or saved evidence text and returns a bounded report with the likely failure family, failure layer, formed status, next move, primary signal, blocked move, and supporting evidence lines.

bea-n does not connect to brokers, networks, DNS, Bluetooth devices, infrastructure, or services. It does not collect credentials, rewrite code, rewrite configuration, apply fixes, or perform admin actions.

## Install

macOS arm64 is currently supported.

```sh
brew tap newssourcecrawler/tap
brew trust newssourcecrawler/tap
brew install bea-n
```

The installed binary should be available as:

```sh
bea-n
```

## Usage

Read evidence from stdin:

```sh
cat evidence.txt | bea-n read auto
```

Read evidence from a file:

```sh
bea-n read auto evidence.txt
```

Return JSON for editor wrappers:

```sh
bea-n read auto --format json evidence.txt
```

Or with stdin:

```sh
cat evidence.txt | bea-n read auto --format json
```

## Example

```sh
cat <<'EOF' | bea-n read auto
TLS handshake failed: certificate verify failed: unknown CA
EOF
```

Example output:

```text
failure layer: tls_handshake
formed status: enough
next move: settle
primary signal: TLS handshake failed: certificate verify failed: unknown CA
blocked move: changing application protocol code before confirming certificate trust, hostname, and TLS boundary
evidence lines:
  - TLS handshake failed: certificate verify failed: unknown CA
```

## JSON output

JSON output is intended for thin editor wrappers such as JetBrains or VS Code plugins.

```json
{
  "tool": "bea-n",
  "version": "0.1.0",
  "source": "stdin",
  "case": {
    "family": "tls",
    "layer": "tls_handshake",
    "formed_status": "enough",
    "next_move": "settle",
    "primary_signal": "TLS handshake failed: certificate verify failed: unknown CA",
    "blocked_move": "changing application protocol code before confirming certificate trust, hostname, and TLS boundary",
    "evidence_lines": [
      "TLS handshake failed: certificate verify failed: unknown CA"
    ]
  },
  "prompt_packet": "Use this path/message/device failure case as bounded evidence..."
}
```

## Supported evidence areas

bea-n can form cases for evidence involving:

- Kafka
- MQTT
- HTTP
- DNS
- TLS
- Bluetooth
- IoT device and gateway paths
- Generic path failures

## Boundaries

bea-n is a local evidence reader and case former.

It does not:

- connect to networks, brokers, devices, DNS servers, or services
- collect or store credentials
- inspect live infrastructure
- rewrite application code
- rewrite configuration
- apply fixes
- perform broker, network, or device administration

The goal is to make noisy evidence easier to reason about before a developer spends time in the wrong place.

## Editor wrappers

The bea-n CLI can be used by editor wrappers. A JetBrains wrapper is available separately:

```text
https://github.com/newssourcecrawler/bea-n-jetbrains
```

Editor wrappers should call:

```sh
bea-n read auto --format json
```
```

and pass selected evidence text through stdin.
