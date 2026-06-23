# Access Log Summary

Parse the `access.log` file located in the working directory and generate a JSON report. You must save your output exactly to `/app/report.json`.

Your JSON file must satisfy the following criteria:
1. The report contains the correct total number of requests under the key `total_requests`.
2. The report contains the correct count of unique IP addresses under the key `unique_ips`.
3. The report identifies the most popular path under the key `top_path`.