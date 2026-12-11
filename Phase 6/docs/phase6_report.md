PHASE VI REPORT
Advanced Programming and Auditing
Project Title: Airline Flight Schedule and Delay Monitoring System Using Oracle Database and PL/SQL
Case Study: RwandAir
Course: INSY 8311 – Database Development with PL/SQL
Academic Year: 2026–2027
Student: Ninziza Jenny Deborah
Student ID: 20251IMA067
________________________________________
1. Introduction
This phase focuses on advanced database programming and auditing for the RwandAir Flight Schedule and Delay Monitoring System. The main objectives were to implement database triggers, enforce restrictions on database operations, maintain audit records, improve database security, and examine SQL performance using SQL Trace and TKPROF.
The implementation was carried out using Oracle Database 21c and PL/SQL in the RWA_PROJECT schema.
2. Holiday Management and Restricted-Day Function
A HOLIDAYS table was created to store holiday information. It contains the holiday ID, holiday date, holiday name, and description.
A function named FN_CHECK_RESTRICTED_DAY was created to determine whether a given date is a restricted day.
The function applies the following rules:
•	Weekdays are restricted.
•	Public holidays are restricted.
•	Weekends that are not public holidays are allowed.
The function was tested with different dates:
Test date	Day or condition	Expected result
07-Dec-2026	Monday	DENIED
06-Dec-2026	Sunday	ALLOWED
02-Jan-2027	Stored holiday	DENIED
The tests confirmed that the function correctly identifies restricted and permitted dates.

**Upcoming Holiday and Month/Year Boundary Handling**

The `FN_CHECK_RESTRICTED_DAY` function checks the holiday table for a record matching the date supplied to the function. It uses `TRUNC()` to compare dates without considering the time portion.

The function does not assume that holidays belong to the current month or year. It compares the complete date, including the year, so holidays at the end of December and the beginning of January can be checked correctly.

For example, a holiday stored as 01-JAN-2027 will be recognized when the function checks 01-JAN-2027, but it will not incorrectly match 01-JAN-2026.

The function returns `DENIED` for weekdays and public holidays, while non-holiday weekends return `ALLOWED`.

3. Database Triggers
   **Why a Compound Trigger Was Used**

A compound trigger was used on the FLIGHT_SCHEDULE table to organize the validation and auditing logic within one trigger structure.

The trigger uses its BEFORE STATEMENT section to identify whether the attempted operation is INSERT, UPDATE, or DELETE. It then calls FN_CHECK_RESTRICTED_DAY to determine whether the operation is permitted.

A simple trigger could also perform this particular statement-level check. However, a compound trigger provides multiple timing sections, such as BEFORE STATEMENT, AFTER STATEMENT, and row-level sections, within one trigger. This makes it more flexible when additional validation or auditing requirements are introduced.

In this project, the compound trigger ensures that restricted-day operations are rejected before they modify the table and that the attempted operation is recorded in the audit log.

4.How Denied Operations Are Recorded**

The procedure PR_LOG_FLIGHT_AUDIT uses the Oracle `PRAGMA AUTONOMOUS_TRANSACTION` feature. This allows the audit logging operation to run independently of the main transaction.

When a restricted operation is attempted, the trigger calls the audit procedure with the result DENIED. The procedure inserts the attempt into FLIGHT_AUDIT_LOG and commits the audit record independently.

After the audit record is saved, the trigger raises an application error to stop the original operation. Even though the attempted operation is rejected, its audit record remains in the database.

The same mechanism records ALLOWED operations. If an error occurs while writing the audit record, the procedure rolls back its own transaction and raises the error.

5. Database Triggers
Triggers were implemented to enforce the restricted-day rules automatically whenever database operations are attempted.
The following triggers were created:
TRG_FLIGHT_SCHEDULE_AUDIT
A compound trigger that checks INSERT, UPDATE, and DELETE operations on FLIGHT_SCHEDULE and prevents restricted-day operations.
TRG_FLIGHT_AUDIT
A simple trigger that prevents restricted-day operations on the FLIGHT table.
TRG_FLIGHT_PERFORMANCE_AUDIT
A simple trigger that prevents restricted-day operations on the FLIGHT_PERFORMANCE table.
The triggers return clear error messages when an operation is denied. The tests confirmed that restricted operations are blocked.
6. Audit Logging
A table named FLIGHT_AUDIT_LOG was created to record database activity.
The audit table stores:
•	Audit ID
•	Database username
•	Date and time of the action
•	Table name
•	Operation performed
•	Result (ALLOWED or DENIED)
•	Details of the operation
The procedure PR_LOG_FLIGHT_AUDIT was created to record both successful and denied attempts.
The audit mechanism was tested using restricted-day operations and an allowed weekend operation. The audit records confirmed that both ALLOWED and DENIED results could be recorded.
An autonomous transaction was used in the logging procedure so that denied attempts could remain recorded even when the attempted database operation was rolled back.

5.1 Unauthorized Access Test
A separate database user named RWA_TEST_USER was created with limited privileges.
The user was granted permission to connect to the database but was not granted permission to read the FLIGHT table in the RWA_PROJECT schema.
When the user attempted to execute:
SELECT * FROM RWA_PROJECT.FLIGHT;
Oracle returned an ORA-00942 error because the user did not have access to the table.
This test demonstrated that database access privileges were being enforced.
The USER_TAB_PRIVS_MADE data dictionary view returned no rows for RWA_TEST_USER, confirming that RWA_PROJECT had not granted this user any direct table privileges. The unauthorized-access test also returned ORA-00942 when the user attempted to query RWA_PROJECT.FLIGHT.
5.2 SQL Injection Protection
A function named FN_SAFE_FLIGHT_LOOKUP was created to perform a parameterized flight-number lookup.
Two tests were performed:
•	A normal lookup using the flight number WB100 returned one matching record.
•	An SQL injection test using an attempted condition that could make a query return all records returned zero matches.
The tests demonstrated that the lookup function treated the supplied value as data rather than executable SQL.
8. SQL Trace and TKPROF Performance Analysis
SQL Trace was enabled to collect information about two database transactions. The resulting trace files were processed using TKPROF to produce readable performance reports.
6.1 Transaction 1
The first transaction counted flights grouped by flight status.
SELECT FLIGHT_STATUS,
       COUNT(*) AS TOTAL_FLIGHTS
FROM FLIGHT_PERFORMANCE
GROUP BY FLIGHT_STATUS
ORDER BY FLIGHT_STATUS;
The query returned the following status totals:
Flight status	Total flights
Delayed	132
En-Route	182
Landed	179
Scheduled	7
6.2 Transaction 2
The second transaction counted flight schedules grouped by origin airport.
SELECT ORIGIN_AIRPORT_ID,
       COUNT(*) AS TOTAL_SCHEDULES
FROM FLIGHT_SCHEDULE
GROUP BY ORIGIN_AIRPORT_ID
ORDER BY TOTAL_SCHEDULES DESC;
The query identified origin airport ID 18 with 501 schedules.
6.3 TKPROF Results Comparison
Performance metric	Transaction 1	Transaction 2
Parse calls	4	12
Execute calls	4	12
Fetch calls	4	12
CPU time	0.00 seconds	0.01 seconds
Elapsed time	0.02 seconds	0.01 seconds
Physical disk reads	0	0
Consistent reads	24	12
Rows processed	16	12
Both transactions completed without physical disk reads.
Transaction 1 recorded 24 consistent reads and 0.02 seconds elapsed time. Transaction 2 recorded 12 consistent reads and 0.01 seconds elapsed time. The Transaction 2 execution plan also showed the use of the IDX_SCHEDULE_ORIGIN index.
The statistics were collected over different numbers of executions: Transaction 1 was recorded four times, while Transaction 2 was recorded twelve times. Therefore, these results are observations from the trace sessions and are not a controlled comparison of single executions.
The TKPROF reports are stored in the project's trace folder.

Working on this phase improved my understanding of advanced PL/SQL programming, database security, triggers, and audit logging. I learned how to use simple and compound triggers to control database operations and how autonomous transactions help preserve audit records even when an operation is denied.

I also gained practical experience using SQL Trace and TKPROF to examine database performance and identify index usage. Although I encountered challenges with database privileges, trigger execution, and trace file configuration, solving these issues improved my troubleshooting skills.

Overall, this phase helped me understand the importance of database security, accountability, and performance monitoring in a real-world airline management system.
10. Testing and Results
The following tests were completed during Phase VI:
Test	Result
Restricted weekday operation	Denied
Weekend operation	Allowed
Public holiday operation	Denied
FLIGHT table restricted operation	Blocked
FLIGHT_SCHEDULE restricted operation	Blocked
FLIGHT_PERFORMANCE restricted operation	Blocked
Audit logging of denied operations	Successful
Audit logging of allowed operation	Successful
Unauthorized table access	Denied
Normal flight-number lookup	Successful
SQL injection attempt	No matching records returned
SQL Trace and TKPROF	Completed for two transactions
Screenshots of important tests and results are stored in the project's screenshots folder.
11. Challenges Encountered
During implementation, several challenges were encountered, including database privilege errors, trigger testing, SQL Trace configuration, and locating the correct Oracle trace files.
These challenges were addressed by checking database connections and privileges, correcting trigger scripts, enabling SQL Trace in the project schema, and using TKPROF to format the trace files.
12. Conclusion
Phase VI successfully implemented advanced programming and auditing features for the RwandAir Flight Schedule and Delay Monitoring System.
The project now includes holiday-based restrictions, database triggers, audit logging, unauthorized-access protection, SQL injection protection, and SQL performance tracing.
The tests demonstrated that restricted operations were blocked, permitted operations were allowed, audit records were maintained, and SQL performance information could be collected and analyzed using TKPROF.
These features improve the system's security, accountability, reliability, and performance monitoring capabilities.

