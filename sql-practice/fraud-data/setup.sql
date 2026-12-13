-- Run from this folder: duckdb, then .read setup.sql
CREATE OR REPLACE VIEW applications AS
SELECT * FROM read_csv_auto('data/Base.csv');
