SHOW CON_NAME;
SHOW PDBS;
SELECT username, default_tablespace, temporary_tablespace
FROM cdb_users
WHERE username = 'NINZIZA_ADMIN'
AND con_id = (
    SELECT con_id
    FROM v$pdbs
    WHERE name = 'B_20251IMA067_NINZIZA_RWA_DB'
);

SELECT tablespace_name,
       file_name,
       bytes/1024/1024 AS size_mb,
       autoextensible,
       maxbytes/1024/1024 AS max_size_mb
FROM cdb_data_files
WHERE tablespace_name IN ('RWA_DATA', 'RWA_IDX')
AND con_id = (
    SELECT con_id
    FROM v$pdbs
    WHERE name = 'B_20251IMA067_NINZIZA_RWA_DB'
);

SELECT tablespace_name,
       file_name,
       bytes/1024/1024 AS size_mb,
       autoextensible,
       maxbytes/1024/1024 AS max_size_mb
FROM cdb_temp_files
WHERE tablespace_name = 'RWA_TEMP'
AND con_id = (
    SELECT con_id
    FROM v$pdbs
    WHERE name = 'B_20251IMA067_NINZIZA_RWA_DB'
);
ARCHIVE LOG LIST;