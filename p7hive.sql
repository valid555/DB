CREATE DATABASE IF NOT EXISTS company_db;
USE company_db;

-- ---------- MANAGED (INTERNAL) TABLE ----------
CREATE TABLE emp_managed (
    emp_id INT,
    emp_name STRING,
    dept STRING,
    salary INT
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ','
STORED AS TEXTFILE;

LOAD DATA LOCAL INPATH '/home/user/emp.csv' INTO TABLE emp_managed;

SELECT * FROM emp_managed;
DESCRIBE FORMATTED emp_managed;

-- ---------- EXTERNAL TABLE ----------
CREATE EXTERNAL TABLE emp_external (
    emp_id INT,
    emp_name STRING,
    dept STRING,
    salary INT
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ','
STORED AS TEXTFILE
LOCATION '/ext_emp';

SELECT * FROM emp_external;
DESCRIBE FORMATTED emp_external;

-- ---------- KEY DIFFERENCE ON DROP ----------
-- Dropping managed table deletes BOTH metadata and HDFS data
DROP TABLE emp_managed;

-- Dropping external table deletes ONLY metadata; /ext_emp/emp.csv stays in HDFS
DROP TABLE emp_external;
