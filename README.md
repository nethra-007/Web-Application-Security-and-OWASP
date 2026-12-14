# Web Application Security & OWASP Testing Lab

A beginner-friendly, controlled web application security project built around the **Identify → Test → Fix → Document** workflow.

## Lab scope and safety

- Target: OWASP Juice Shop, an intentionally vulnerable training application.
- Exposure: Docker Compose binds the target to `127.0.0.1:3000` only.
- Test only this local lab or systems for which you have explicit written permission.
- Do not expose the vulnerable container to the internet or a public network.
- This repository is a lab framework and report template. Findings must be verified in your own run; do not claim a vulnerability was found or fixed unless you have evidence.

## Project objectives

1. Understand HTTP requests/responses, cookies, sessions, authentication and authorization.
2. Study the OWASP Top 10:2025 categories.
3. Practice safe, authorized testing with Juice Shop and Burp Suite Community / OWASP ZAP.
4. Record evidence, impact, remediation and retest results.

## Requirements

- Kali Linux (or another Linux host) with Docker Engine and Docker Compose plugin.
- A modern browser.
- Optional: Burp Suite Community Edition and OWASP ZAP.
- Enough free disk space for the Juice Shop image.

## Quick start

From this repository directory:

```bash
docker compose up -d
docker compose ps
```

Open:

```text
http://127.0.0.1:3000
```

Check container logs:

```bash
docker compose logs --tail=100 juice-shop
```

Stop the lab:

```bash
docker compose down
```

Remove the container and its data (if any):

```bash
docker compose down -v
```

The Compose file maps the application to localhost only. Keep that setting unchanged.

## Suggested workflow

| Phase | Activity | Evidence to save |
|---|---|---|
| Identify | Map application features, inspect routes and security headers | Screenshots, notes |
| Test | Reproduce a selected issue in the local training app | Sanitized request/response, steps |
| Fix | Apply a mitigation in a separate demo app or controlled code example | Patch or code diff |
| Document | Write finding, impact, remediation and retest result | Completed report |

**Important:** Juice Shop is intentionally vulnerable. Changing its configuration does not automatically remediate its built-in challenges. Demonstrate fixes in a separate safe example or document the appropriate developer-side remediation, then verify the corrected implementation.

## Repository map

```text
.
├── README.md
├── docker-compose.yml
├── .gitignore
├── LICENSE
├── requirements.txt
├── docs/
│   ├── 01-http-fundamentals.md
│   ├── 02-owasp-top-10-2025.md
│   ├── 03-lab-setup-and-safety.md
│   └── 04-testing-workflow.md
├── reports/
│   ├── vulnerability-report-template.md
│   └── findings-register.csv
├── remediation/
│   └── secure-coding-examples.md
├── scripts/
│   ├── check_lab.sh
│   └── stop_lab.sh
└── evidence/
    └── README.md
```

## Submission checklist

- [ ] Lab starts and is reachable at localhost.
- [ ] HTTP lifecycle and session concepts explained.
- [ ] OWASP Top 10:2025 analysis completed.
- [ ] At least two findings reproduced in the authorized lab.
- [ ] Each finding has evidence and a severity rationale.
- [ ] Remediation guidance is documented.
- [ ] A corrected example is retested where applicable.
- [ ] Demo walkthrough recorded.
- [ ] No secrets, personal data, or real target information committed.

## References

- OWASP Top 10: https://owasp.org/Top10/
- OWASP Juice Shop: https://owasp.org/www-project-juice-shop/
- Juice Shop project: https://github.com/juice-shop/juice-shop
- PortSwigger Web Security Academy: https://portswigger.net/web-security
- OWASP ZAP: https://www.zaproxy.org/
