-- @owner: guochongtao
-- @testpoint: range分区表join查询

--step1:建表造数据 t_partition_0070_01; expect:成功
DROP TABLE IF EXISTS t_partition_0070_01;

CREATE TABLE t_partition_0070_01 (
    c_id INT,
    c_d_id NUMERIC,
    c_w_id INT,
    c_first VARCHAR(16),
    c_middle CHAR(2),
    c_last VARCHAR(16),
    c_street_1 TEXT,
    c_street_2 VARCHAR(60),
    c_city VARCHAR(60),
    c_state CHAR(2),
    c_zip CHAR(9),
    c_phone CHAR(16),
    c_since TIMESTAMP,
    c_credit CHAR(2),
    c_credit_lim NUMERIC(12, 2),
    c_discount NUMERIC(4, 4),
    c_balance NUMERIC(12, 2),
    c_ytd_payment NUMERIC(12, 2),
    c_payment_cnt INT,
    c_delivery_cnt INT,
    c_data VARCHAR(500)
);

DROP INDEX IF EXISTS t_partition_0070_01_1;
DROP INDEX IF EXISTS t_partition_0070_01_2;
DROP INDEX IF EXISTS t_partition_0070_01_3;
DROP INDEX IF EXISTS t_partition_0070_01_4;
DROP INDEX IF EXISTS t_partition_0070_01_6;
DROP INDEX IF EXISTS t_partition_0070_01_7;
DROP INDEX IF EXISTS t_partition_0070_01_8;
DROP INDEX IF EXISTS t_partition_0070_01_9;

CREATE INDEX t_partition_0070_01_1 ON t_partition_0070_01 (c_id);
CREATE INDEX t_partition_0070_01_2 ON t_partition_0070_01 (c_d_id);
CREATE INDEX t_partition_0070_01_3 ON t_partition_0070_01 (c_w_id);
CREATE INDEX t_partition_0070_01_4 ON t_partition_0070_01 (c_credit_lim);
CREATE INDEX t_partition_0070_01_6 ON t_partition_0070_01 (c_street_2);
CREATE INDEX t_partition_0070_01_7 ON t_partition_0070_01 (c_city);
CREATE INDEX t_partition_0070_01_8 ON t_partition_0070_01 (c_zip);
CREATE INDEX t_partition_0070_01_9 ON t_partition_0070_01 (c_since);

INSERT INTO t_partition_0070_01 (c_id, c_w_id, c_street_1, c_city)
VALUES (generate_series(1, 10), generate_series(1, 10), 'a_streetstreetstreet', 'a_citycitycitycitycity');

-- Step 2: 创建表 t_partition_0070_02 并插入数据
DROP TABLE IF EXISTS t_partition_0070_02;

CREATE TABLE t_partition_0070_02 (
    c_int INTEGER,
    c_smallint INT,
    c_bigint BIGINT,
    c_decimal DECIMAL,
    c_numeric NUMERIC,
    c_real REAL,
    c_double DOUBLE PRECISION,
    c_money VARCHAR(20),
    c_character_varying CHARACTER VARYING(1024),
    c_varchar VARCHAR(20),
    c_char CHAR(1024),
    c_text TEXT,
    c_bytea VARCHAR(20),
    c_timestamp_without VARCHAR(100),
    c_timestamp_with VARCHAR(100),
    c_boolean BOOLEAN,
    c_oid VARCHAR(50),
    c_character VARCHAR(50),
    c_interval VARCHAR(50),
    c_date DATE,
    c_time_without VARCHAR(100),
    c_time_with VARCHAR(100),
    c_integer INTEGER,  
    c_double_precision DOUBLE PRECISION,  
    c_dec VARCHAR(50),
    c_numeric_1 NUMERIC(3, 2),
    c_varchar2 VARCHAR(100)  
);

INSERT INTO t_partition_0070_02 (c_int, c_date)
VALUES (generate_series(1, 10), '2021-01-01 00:00:00');

-- Step 3: 创建分区表 t_partition_0070_03 并插入数据
DROP TABLE IF EXISTS t_partition_0070_03;

CREATE TABLE t_partition_0070_03 (
    wd_tinyint SMALLINT,
    wd_smallint SMALLINT,
    wd_int INTEGER,
    wd_bigint BIGINT,
    wd_numeric NUMERIC,
    wd_real REAL,
    wd_double DOUBLE PRECISION,
    wd_decimal DECIMAL,
    wd_varchar VARCHAR(100),
    wd_char CHAR(30),
    wd_varchar2 VARCHAR(100), 
    wd_text TEXT,
    wd_timestamptz VARCHAR(100),
    wd_timestamp VARCHAR(100),
    wd_date DATE,
    wd_time VARCHAR(100),
    wd_timetz VARCHAR(100),
    wd_interval VARCHAR(100),
    wd_smalldatetine VARCHAR(100),
    wd_text1 TEXT,
    wd_int1 INTEGER,
    wd_varchar1 VARCHAR(100),
    wd_num NUMERIC,
    wd_num1 NUMERIC,
    wd_char1 CHAR(20),
    wd_char2 CHAR(20),
    wd_date4 DATE,
    wd_date5 DATE
)
PARTITION BY RANGE (wd_date4);

CREATE TABLE t_partition_0070_03_part1 PARTITION OF t_partition_0070_03
FOR VALUES FROM (MINVALUE) TO ('2014-12-01');

CREATE TABLE t_partition_0070_03_part2 PARTITION OF t_partition_0070_03
FOR VALUES FROM ('2014-12-01') TO ('2020-12-01');

CREATE TABLE t_partition_0070_03_part3 PARTITION OF t_partition_0070_03
FOR VALUES FROM ('2020-12-01') TO ('2025-12-01');

CREATE TABLE t_partition_0070_03_part4 PARTITION OF t_partition_0070_03
FOR VALUES FROM ('2025-12-01') TO ('2030-12-01');

CREATE TABLE t_partition_0070_03_part5 PARTITION OF t_partition_0070_03
FOR VALUES FROM ('2030-12-01') TO ('2035-12-01');

CREATE TABLE t_partition_0070_03_part6 PARTITION OF t_partition_0070_03
FOR VALUES FROM ('2035-12-01') TO ('2040-12-01');

CREATE TABLE t_partition_0070_03_part7 PARTITION OF t_partition_0070_03
FOR VALUES FROM ('2040-12-01') TO ('2045-12-01');

CREATE TABLE t_partition_0070_03_part8 PARTITION OF t_partition_0070_03
FOR VALUES FROM ('2045-12-01') TO ('2050-12-01');

CREATE TABLE t_partition_0070_03_part9 PARTITION OF t_partition_0070_03
FOR VALUES FROM ('2050-12-01') TO ('2055-12-01');

CREATE TABLE t_partition_0070_03_part10 PARTITION OF t_partition_0070_03
FOR VALUES FROM ('2055-12-01') TO ('9999-12-31');  

INSERT INTO t_partition_0070_03 (wd_int, wd_varchar, wd_date4)
VALUES (generate_series(1, 10), 'aaaa', '2021-01-01 00:00:00');

-- Step 4: 执行 JOIN 查询
SELECT t2.c_int, t2.c_date::VARCHAR
FROM t_partition_0070_02 t2
WHERE t2.c_int = 5
INTERSECT ALL
SELECT t1.c_w_id, t3.wd_date::VARCHAR
FROM t_partition_0070_03 t3
INNER JOIN t_partition_0070_01 t1 ON t3.wd_int = t1.c_id
WHERE t1.c_city LIKE 'a%' AND LENGTH(t1.c_street_1) >= 15
  AND t1.c_w_id = 5 AND t3.wd_varchar LIKE 'a%'
ORDER BY 1, 2;

-- Step 5: 清理环境
DROP TABLE IF EXISTS t_partition_0070_01;
DROP TABLE IF EXISTS t_partition_0070_02;
DROP TABLE IF EXISTS t_partition_0070_03;