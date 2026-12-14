# Secure Coding Examples

These are defensive patterns to adapt to the application's actual language and framework. They are not proof that the Juice Shop training target has been fixed.

## SQL injection prevention

Avoid building SQL statements by concatenating untrusted input.

**Unsafe pattern (do not use):**

```python
query = "SELECT * FROM users WHERE email = '" + email + "'"
```

**Safer pattern (parameterized query):**

```python
cursor.execute(
    "SELECT id, email FROM users WHERE email = ?",
    (email,)
)
```

The placeholder syntax varies by database driver. Use the driver's parameter-binding API.

## Access control

- Check authorization on the server for every protected operation.
- Derive the acting user from the authenticated server-side session, not a client-supplied user ID.
- Check ownership or role before returning or changing an object.
- Deny by default.
- Add tests for both allowed and denied users.

## Cross-site scripting (XSS)

- Use framework auto-escaping for HTML output.
- Avoid inserting untrusted strings with unsafe DOM APIs such as `innerHTML`.
- Use context-appropriate output encoding.
- Apply Content Security Policy as defense in depth, not as a replacement for safe output handling.

## Authentication and sessions

- Store passwords with a modern password-hashing function designed for passwords (such as Argon2id, bcrypt or scrypt) using appropriate parameters.
- Rate-limit authentication attempts and monitor abuse.
- Use HTTPS in production.
- Set session cookies with appropriate `Secure`, `HttpOnly` and `SameSite` attributes.
- Rotate session identifiers after login and privilege changes; invalidate sessions at logout.

## Security configuration

- Remove default credentials and unnecessary services.
- Keep dependencies and runtime components patched.
- Avoid detailed stack traces in production responses.
- Set security headers appropriate to the application.
- Store secrets outside source control.
