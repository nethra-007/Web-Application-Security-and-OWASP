# 01 — Web Application and HTTP Fundamentals

## Request/response lifecycle

1. The browser resolves a hostname (DNS) and establishes a connection.
2. For HTTPS, TLS protects the connection and authenticates the server certificate.
3. The browser sends an HTTP request containing a method, path, headers and optional body.
4. The server routes the request, validates input, checks authentication and authorization, and performs application logic.
5. The server returns a status code, response headers and an optional body.
6. The browser renders the response and may store permitted cookies.

## Example request

```http
GET / HTTP/1.1
Host: 127.0.0.1:3000
Accept: text/html
```

## Common methods

| Method | Typical purpose |
|---|---|
| GET | Retrieve a resource |
| POST | Submit data or request an action |
| PUT | Replace a resource |
| PATCH | Partially update a resource |
| DELETE | Delete a resource |

## Common status codes

| Code | Meaning |
|---|---|
| 200 | OK |
| 201 | Created |
| 301 / 302 | Redirect |
| 400 | Bad Request |
| 401 | Authentication required or failed |
| 403 | Forbidden |
| 404 | Not Found |
| 500 | Internal Server Error |

## Cookies and sessions

A cookie is browser-stored data sent with matching requests. A session is server-side state associated with a session identifier, often stored in a cookie. Session identifiers should be unpredictable, rotated after authentication or privilege changes, protected with HTTPS, and invalidated at logout.

Security-relevant cookie attributes:
- `Secure`: send only over HTTPS.
- `HttpOnly`: prevent JavaScript from reading the cookie.
- `SameSite`: helps control cross-site cookie sending.

## Authentication vs authorization

- **Authentication:** Who are you? Example: validating a login.
- **Authorization:** What are you allowed to do? Example: checking whether the signed-in user may view a particular record.

A successful login must never be treated as permission to access every resource.
