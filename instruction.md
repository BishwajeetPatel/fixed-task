There is an access log at /app/access.log. Each line follows an Apache-style
combined log format: it starts with the client IP, followed by a timestamp,
a quoted request line (e.g. "GET /index.html HTTP/1.1"), a status code, and
a size.

Parse the log and write a JSON report to /app/report.json containing exactly
these three keys:

1. "total_requests" - integer, the number of non-blank lines in the log.
2. "unique_ips" - integer, the number of distinct client IPs (the first
   whitespace-separated field on each line).
3. "top_path" - string, the request path (e.g. "/index.html") requested most
   often across all GET/POST/PUT/DELETE/HEAD/PATCH lines.

Success criteria:

1. /app/report.json exists and contains valid JSON.
2. "total_requests" equals the actual number of log lines.
3. "unique_ips" equals the actual number of distinct client IPs in the log.
4. "top_path" equals the most frequently requested path in the log.
