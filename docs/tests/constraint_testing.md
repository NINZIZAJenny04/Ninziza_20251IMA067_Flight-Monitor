# Constraint Testing

## 1. Introduction

This document records the tests performed to verify that the database constraints in the RwandAir Flight Schedule and Delay Monitoring System are working correctly.

## 2. Constraint Test Results

| Test | Expected Error | Result |
|---|---|---|
| Duplicate primary key | ORA-00001 | Passed |
| Invalid foreign key | ORA-02291 | Passed |
| Invalid flight status | ORA-02290 | Passed |
| NULL flight status | ORA-01400 | Passed |

## 3. Conclusion

All four constraint tests passed. Oracle correctly rejected invalid records, confirming that the primary key, foreign key, CHECK, and NOT NULL constraints are functioning as expected.
