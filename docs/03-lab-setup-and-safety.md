# 03 — Lab Setup and Safety

## Scope

The only target in this starter lab is the local OWASP Juice Shop container at:

`http://127.0.0.1:3000`

The Docker port binding deliberately uses `127.0.0.1`, not `0.0.0.0`. Do not change it to a public or LAN interface.

## Prerequisites

On Kali Linux, check:

```bash
docker --version
docker compose version
systemctl is-active docker
```

If Docker is missing, install it using the current official Docker Engine instructions for your Kali/Debian base. Do not run random installation scripts from untrusted sources.

## Start

From the project root:

```bash
docker compose pull
docker compose up -d
docker compose ps
```

Open `http://127.0.0.1:3000` in your browser.

## Verify

```bash
curl -I http://127.0.0.1:3000
```

A response confirms that the local web server is responding. Record the actual status and headers you observe; do not assume a specific response in advance.

## Stop

```bash
docker compose down
```

## Safety rules

- Use only the local Juice Shop target in this lab.
- Do not scan public IP addresses or third-party websites.
- Do not expose the container beyond localhost.
- Use dummy accounts and synthetic data only.
- Do not commit passwords, tokens, cookies, session IDs, HAR files or packet captures.
- Keep screenshots free of personal information.
- Stop the container when testing is complete.
