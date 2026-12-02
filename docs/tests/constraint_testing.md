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

## 4. Foreign Key Delete Rules

The database uses the following delete rules to maintain referential integrity.

| Foreign Key Constraint | Table | Delete Rule |
|---|---|---|
| FK_FLIGHT_AIRLINE | FLIGHT | NO ACTION |
| FK_PERFORMANCE_SCHEDULE | FLIGHT_PERFORMANCE | CASCADE |
| FK_SCHEDULE_ORIGIN_AIRPORT | FLIGHT_SCHEDULE | NO ACTION |
| FK_SCHEDULE_FLIGHT | FLIGHT_SCHEDULE | NO ACTION |
| FK_SCHEDULE_DEST_AIRPORT | FLIGHT_SCHEDULE | NO ACTION |

**Explanation:**

- NO ACTION prevents deleting a parent record when related child records exist.
- CASCADE automatically deletes related performance records when their schedule record is deleted.

The delete rules were verified using Oracle's USER_CONSTRAINTS data dictionary view.
