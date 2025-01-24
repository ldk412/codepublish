-- @owner: guochongtao
-- @testpoint: 带全局索引的分区表,带分区查询的select语句走bitmap scan时查询,结果正确

--step01:创建分区表 expect:成功

DROP TABLE IF EXISTS t_ddl_partiton_0082;

CREATE TABLE t_ddl_partiton_0082 (
    c_id INT,
    c_d_id INT NOT NULL,
    c_w_id INT NOT NULL,
    c_first VARCHAR(50) NOT NULL,
    c_middle CHAR(2),
    c_last VARCHAR(50),
    c_street_1 VARCHAR(10485760),
    c_street_2 VARCHAR(20),
    c_city VARCHAR(20),
    c_phone CHAR(16),
    c_since TIMESTAMP,
    c_end DATE,
    c_credit FLOAT8,
    c_credit_lim NUMERIC(12, 2),
    c_ytd_payment REAL,
    c_payment_cnt INT,
    c_delivery_cnt BOOLEAN,
    c_blob BYTEA,
    c_text TEXT,
    c_clob TEXT
)
PARTITION BY RANGE (c_id, c_since);

-- 创建具体的分区
CREATE TABLE t_ddl_partiton_0082_p1 PARTITION OF t_ddl_partiton_0082
FOR VALUES FROM (MINVALUE, MINVALUE) TO (501, '2021-05-10');

CREATE TABLE t_ddl_partiton_0082_p2 PARTITION OF t_ddl_partiton_0082
FOR VALUES FROM (501, '2021-05-10') TO (1001, '2022-05-10');

CREATE TABLE t_ddl_partiton_0082_p3 PARTITION OF t_ddl_partiton_0082
FOR VALUES FROM (1001, '2022-05-10') TO (1501, '2023-05-10');

CREATE TABLE t_ddl_partiton_0082_p4 PARTITION OF t_ddl_partiton_0082
FOR VALUES FROM (1501, '2023-05-10') TO (2001, '2024-05-10');

CREATE TABLE t_ddl_partiton_0082_p5 PARTITION OF t_ddl_partiton_0082
FOR VALUES FROM (2001, '2024-05-10') TO (MAXVALUE, MAXVALUE);

-- Step 02: 创建索引; expect:成功
CREATE INDEX t_ddl_partiton_index_0082 ON t_ddl_partiton_0082 (c_id, c_since);

-- Step 03: 插入数据; expect:成功
INSERT INTO t_ddl_partiton_0082 (c_id, c_d_id, c_w_id, c_first, c_since)
SELECT s, 10000, 10000, 'first', '2021-05-09'::timestamp
FROM generate_series(1, 500) AS s;

INSERT INTO t_ddl_partiton_0082 (c_id, c_d_id, c_w_id, c_first, c_since)
SELECT s, 10000, 10000, 'first', '2022-05-09'::timestamp
FROM generate_series(501, 1000) AS s;

INSERT INTO t_ddl_partiton_0082 (c_id, c_d_id, c_w_id, c_first, c_since)
SELECT s, 10000, 10000, 'first', '2023-05-09'::timestamp
FROM generate_series(1001, 1500) AS s;

-- Step 04: 执行 bitmap 查询; expect:成功
SELECT MAX(c_id) FROM t_ddl_partiton_0082 
WHERE c_id < 10 OR c_id > 400;

-- Step 05: 按分区查询; expect:成功
SELECT MAX(c_id) FROM t_ddl_partiton_0082_p1;

-- Step 06: 清理环境; expect:成功
DROP TABLE t_ddl_partiton_0082 CASCADE;
