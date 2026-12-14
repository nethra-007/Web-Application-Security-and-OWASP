# 04 — Identify → Test → Fix → Document

## 1. Identify

- Browse the application normally.
- List key features and user roles.
- Inspect requests and responses in browser developer tools or Burp Proxy.
- Note possible trust boundaries and sensitive actions.
- Record a hypothesis; do not label it a confirmed vulnerability yet.

## 2. Test

- Confirm the target is `127.0.0.1:3000`.
- Use a dedicated test account and dummy data.
- Change one input or condition at a time.
- Record exact, repeatable steps and observed behavior.
- Avoid destructive actions and excessive request rates.
- Capture only sanitized evidence.

## 3. Fix

Juice Shop is deliberately vulnerable and intended for training. Do not claim that the training target has been fixed simply because a report recommends a fix.

For a genuine fix demonstration:
- Create or use a separate minimal demo application.
- Apply the secure coding control (for example, parameterized database queries).
- Add a regression test.
- Retest the corrected demo and record the result.

## 4. Document

Complete `reports/vulnerability-report-template.md` for each confirmed finding.

Use a severity rating supported by the observed impact and prerequisites. If evidence is insufficient, label the issue “Needs validation”.

## Suggested first exercises

1. Map the application's normal pages and features.
2. Inspect a normal HTTP request and response.
3. Observe cookie attributes without copying cookie values into the report.
4. Study one access-control challenge using the Juice Shop training instructions.
5. Record one finding only after reproducing it and capturing evidence.

Use the official Juice Shop documentation and challenge guidance. Keep testing inside the local lab.
