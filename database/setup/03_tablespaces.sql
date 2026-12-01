-- Phase III: Tablespace Creation
-- Student ID: 20251IMA067
-- Group: B
-- Project: RwandAir Flight Schedule and Delay Monitoring System

-- 1. Data tablespace
CREATE TABLESPACE rwa_data
DATAFILE 'C:\USERS\FAMILLY\DOWNLOADS\ORADATA\ORCL\RWA_DATA01.DBF'
SIZE 100M
AUTOEXTEND ON NEXT 10M MAXSIZE 1G;

-- 2. Index tablespace
CREATE TABLESPACE rwa_idx
DATAFILE 'C:\USERS\FAMILLY\DOWNLOADS\ORADATA\ORCL\RWA_IDX01.DBF'
SIZE 50M
AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

-- 3. Temporary tablespace
CREATE TEMPORARY TABLESPACE rwa_temp
TEMPFILE 'C:\USERS\FAMILLY\DOWNLOADS\ORADATA\ORCL\RWA_TEMP01.DBF'
SIZE 50M
AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

-- 4. Set default and temporary tablespaces
ALTER USER ninziza_admin
DEFAULT TABLESPACE rwa_data
TEMPORARY TABLESPACE rwa_temp;

-- 5. Give unlimited quota
ALTER USER ninziza_admin QUOTA UNLIMITED ON rwa_data;
ALTER USER ninziza_admin QUOTA UNLIMITED ON rwa_idx;
SELECT tablespace_name
FROM user_tablespaces
WHERE tablespace_name IN ('RWA_DATA', 'RWA_IDX', 'RWA_TEMP');
SELECT username, default_tablespace, temporary_tablespace
FROM user_users;
ALTER USER ninziza_admin
DEFAULT TABLESPACE rwa_data
TEMPORARY TABLESPACE rwa_temp;

-- Verify data and index tablespaces
SELECT tablespace_name, file_name, bytes/1024/1024 AS size_mb,
       autoextensible, maxbytes/1024/1024 AS max_size_mb
FROM dba_data_files
WHERE tablespace_name IN ('RWA_DATA', 'RWA_IDX');

-- Verify temporary tablespace
SELECT tablespace_name, file_name, bytes/1024/1024 AS size_mb,
       autoextensible, maxbytes/1024/1024 AS max_size_mb
FROM dba_temp_files
WHERE tablespace_name = 'RWA_TEMP';