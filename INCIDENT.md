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
