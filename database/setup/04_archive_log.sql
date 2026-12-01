-- Phase III: Archive Logging Configuration
-- Student ID: 20251IMA067
-- Group: B
-- Project: RwandAir Flight Schedule and Delay Monitoring System

-- Check current archive log mode
ARCHIVE LOG LIST;

-- Explanation:
-- Archive logging is configured at the Container Database (CDB) level.
-- It cannot be enabled independently for only one Pluggable Database (PDB).
-- Enabling ARCHIVELOG mode requires restarting the CDB in MOUNT mode.
-- This configuration is not changed because it is a local installation
-- and the assignment requires checking and explaining the current mode.