CREATE OR REPLACE VIEW applications AS
SELECT * FROM read_csv_auto('/Users/hariharansureshkumar/account-opening-fraud/data/raw/Base.csv');
