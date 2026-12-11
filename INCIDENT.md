## Fault 1: Incorrect management port calculation

Symptom: The management port test expected 9153 but the original calculation returned 10503.
Cause: The seed was multiplied by 100 instead of 10.
Fix: Changed the multiplier from 100 to 10 in linkwatch.py.
Prevent: Add unit tests for management port calculations.
