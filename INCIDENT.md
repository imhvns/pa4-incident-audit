## Fault 1: Incorrect management port calculation

Symptom: The management port test expected 9153 but the original calculation returned 10503.
Cause: The seed was multiplied by 100 instead of 10.
Fix: Changed the multiplier from 100 to 10 in linkwatch.py.
Prevent: Add unit tests for management port calculations.
## Fault 2: Incorrect average latency calculation

Symptom: The sample summary reported 5.0 instead of the expected 10.0.
Cause: The average latency was divided by all records instead of only the devices that were up.
Fix: Changed the divisor to len(up) in linkwatch.py.
Prevent: Add tests for average latency when some devices are down.
## Fault 3: Incorrect HTTP status code

Symptom: The service returned HTTP 500 when devices were down instead of HTTP 503.
Cause: The status_code function returned the wrong status code.
Fix: Changed the return value from 500 to 503 in linkwatch.py.
Prevent: Add tests for HTTP responses when devices are unavailable.
## Fault 4: Incorrect Docker exposed port

Symptom: The Dockerfile exposed port 8080 while the application listens on port 8815.
Cause: The exposed port did not match the application port.
Fix: Changed EXPOSE 8080 to EXPOSE 8815 in Dockerfile.
Prevent: Keep Docker port configuration consistent with the application.
## Fault 5: Incorrect Compose port mapping

Symptom: Compose forwarded traffic to container port 80 instead of port 8815.
Cause: The container port was configured incorrectly.
Fix: Changed the mapping to 8815:8815 in compose.yaml.
Prevent: Verify the application's listening port before configuring Compose.
## Fault 6: CI ignores failed tests

Symptom: The GitHub Actions test step could succeed even when pytest reported failures.
Cause: The command used || true to ignore the test exit code.
Fix: Removed || true from the pytest command in .github/workflows/ci.yml.
Prevent: Require successful tests before allowing the pipeline to continue.
## Fault 7: Invalid Jenkins polling schedule

Symptom: The SCM polling schedule contained only four cron fields.
Cause: Jenkins cron schedules require five fields.
Fix: Changed the schedule to '* * * * *' in Jenkinsfile.
Prevent: Validate cron expressions before committing pipeline changes.
## Fault 8: Ansible handler name mismatch

Symptom: The tasks referenced a handler name that did not match the registered handler.
Cause: The notifications used lowercase linkwatch while the handler used uppercase Linkwatch.
Fix: Changed all three notifications in ansible/site.yml to match Restart Linkwatch.
Prevent: Use consistent handler names and validate playbooks before deployment.
