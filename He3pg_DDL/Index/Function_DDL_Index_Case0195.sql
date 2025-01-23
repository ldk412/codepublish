-- @owner: linruichao
-- @testpoint: opclass:操作符类:列存,合理报错

--建表：列存
DROP TABLE if EXISTS tb2 CASCADE;
CREATE TABLE tb2 (
     c_int INT,
     c_float FLOAT4,
     c_timestamp TIMESTAMP,
     c_cidr CIDR,
     c_time TIME,
     c_text TEXT,
     c_clob TEXT,
     c_numeric NUMERIC,
     c_varchar VARCHAR,
     c_bytea BYTEA,
     c_bool BOOL,
     c_money NUMERIC,
     c_date DATE,
     c_inet INET
);

--建索引指定操作符簇
CREATE INDEX idx_01 ON tb2 USING BTREE (c_int int4_ops);
CREATE INDEX idx_02 ON tb2 USING BTREE (c_float float4_ops);
CREATE INDEX idx_03 ON tb2 USING BTREE (c_timestamp timestamp_ops);
CREATE INDEX idx_04 ON tb2 USING BTREE (c_cidr cidr_ops);
CREATE INDEX idx_05 ON tb2 USING BTREE (c_time time_ops);
CREATE INDEX idx_06 ON tb2 USING BTREE (c_text text_ops);
CREATE INDEX idx_07 ON tb2 USING BTREE (c_timestamp timestamp_ops);
CREATE INDEX idx_08 ON tb2 USING BTREE (c_numeric numeric_ops);
CREATE INDEX idx_09 ON tb2 USING BTREE (c_varchar varchar_ops);
CREATE INDEX idx_10 ON tb2 USING BTREE (c_bytea bytea_ops);
CREATE INDEX idx_11 ON tb2 USING BTREE (c_bool bool_ops);
CREATE INDEX idx_12 ON tb2 USING BTREE (c_money numeric_ops);
CREATE INDEX idx_14 ON tb2 USING BTREE (c_inet inet_ops);
SELECT relname FROM pg_class WHERE relname LIKE 'idx_%' ORDER BY relname;

--建表：列存临时表
DROP TABLE if EXISTS tb2 CASCADE;
CREATE TEMPORARY TABLE tb2 (
   c_int INT,
   c_float FLOAT4,
   c_smalldatetime TIMESTAMP,
   c_cidr CIDR,
   c_time TIME,
   c_text TEXT,
   c_clob TEXT,
   c_timestamp TIMESTAMP,
   c_numeric NUMERIC,
   c_varchar VARCHAR,
   c_bytea BYTEA,
   c_bool BOOL,
   c_money MONEY,
   c_date DATE,
   c_inet INET
);

--建索引指定操作符簇
CREATE INDEX idx_16 ON tb2 USING BTREE (c_int int4_ops);
CREATE INDEX idx_17 ON tb2 USING BTREE (c_float float4_ops);
CREATE INDEX idx_18 ON tb2 USING BTREE (c_smalldatetime timestamp_ops);
CREATE INDEX idx_19 ON tb2 USING BTREE (c_cidr cidr_ops);
CREATE INDEX idx_20 ON tb2 USING BTREE (c_time time_ops);
CREATE INDEX idx_21 ON tb2 USING BTREE (c_text text_ops);
CREATE INDEX idx_22 ON tb2 USING BTREE (c_timestamp timestamp_ops);
CREATE INDEX idx_23 ON tb2 USING BTREE (c_numeric numeric_ops);
CREATE INDEX idx_24 ON tb2 USING BTREE (c_varchar varchar_ops);
CREATE INDEX idx_25 ON tb2 USING BTREE (c_bytea bytea_ops);
CREATE INDEX idx_26 ON tb2 USING BTREE (c_bool bool_ops);
CREATE INDEX idx_27 ON tb2 USING BTREE (c_money money_ops);
CREATE INDEX idx_29 ON tb2 USING BTREE (c_inet inet_ops);


--建表：列存分区表
DROP TABLE if EXISTS tb2 CASCADE;
CREATE TABLE tb2 (
     c_int INT,
     c_float FLOAT4,
     c_smalldatetime TIMESTAMP,  -- 使用 TIMESTAMP 替代 smalldatetime
     c_cidr CIDR,
     c_time TIME,
     c_text TEXT,
     c_clob TEXT,                -- 使用 TEXT 替代 clob
     c_timestamp TIMESTAMP,
     c_numeric NUMERIC,
     c_varchar VARCHAR,
     c_bytea BYTEA,
     c_bool BOOL,
     c_money MONEY,
     c_date DATE,
     c_inet INET
) PARTITION BY RANGE (c_int);
CREATE TABLE tb2_p1 PARTITION OF tb2 FOR VALUES FROM (MINVALUE) TO (100);
CREATE TABLE tb2_p2 PARTITION OF tb2 FOR VALUES FROM (100) TO (1000);
CREATE TABLE tb2_p3 PARTITION OF tb2 FOR VALUES FROM (1000) TO (5000);
CREATE TABLE tb2_p4 PARTITION OF tb2 FOR VALUES FROM (5000) TO (10001);

--建索引指定操作符簇
CREATE INDEX idx_16_p1 ON tb2_p1 USING BTREE (c_int int4_ops);
CREATE INDEX idx_16_p2 ON tb2_p2 USING BTREE (c_int int4_ops);
CREATE INDEX idx_16_p3 ON tb2_p3 USING BTREE (c_int int4_ops);
CREATE INDEX idx_16_p4 ON tb2_p4 USING BTREE (c_int int4_ops);
CREATE INDEX idx_17_p1 ON tb2_p1 USING BTREE (c_float float4_ops);
CREATE INDEX idx_17_p2 ON tb2_p2 USING BTREE (c_float float4_ops);
CREATE INDEX idx_17_p3 ON tb2_p3 USING BTREE (c_float float4_ops);
CREATE INDEX idx_17_p4 ON tb2_p4 USING BTREE (c_float float4_ops);
CREATE INDEX idx_18_p1 ON tb2_p1 USING BTREE (c_smalldatetime timestamp_ops);
CREATE INDEX idx_18_p2 ON tb2_p2 USING BTREE (c_smalldatetime timestamp_ops);
CREATE INDEX idx_18_p3 ON tb2_p3 USING BTREE (c_smalldatetime timestamp_ops);
CREATE INDEX idx_18_p4 ON tb2_p4 USING BTREE (c_smalldatetime timestamp_ops);
CREATE INDEX idx_19_p1 ON tb2_p1 USING BTREE (c_cidr cidr_ops);
CREATE INDEX idx_19_p2 ON tb2_p2 USING BTREE (c_cidr cidr_ops);
CREATE INDEX idx_19_p3 ON tb2_p3 USING BTREE (c_cidr cidr_ops);
CREATE INDEX idx_19_p4 ON tb2_p4 USING BTREE (c_cidr cidr_ops);
CREATE INDEX idx_20_p1 ON tb2_p1 USING BTREE (c_time time_ops);
CREATE INDEX idx_20_p2 ON tb2_p2 USING BTREE (c_time time_ops);
CREATE INDEX idx_20_p3 ON tb2_p3 USING BTREE (c_time time_ops);
CREATE INDEX idx_20_p4 ON tb2_p4 USING BTREE (c_time time_ops);
CREATE INDEX idx_21_p1 ON tb2_p1 USING BTREE (c_text text_ops);
CREATE INDEX idx_21_p2 ON tb2_p2 USING BTREE (c_text text_ops);
CREATE INDEX idx_21_p3 ON tb2_p3 USING BTREE (c_text text_ops);
CREATE INDEX idx_21_p4 ON tb2_p4 USING BTREE (c_text text_ops);
CREATE INDEX idx_22_p1 ON tb2_p1 USING BTREE (c_timestamp timestamp_ops);
CREATE INDEX idx_22_p2 ON tb2_p2 USING BTREE (c_timestamp timestamp_ops);
CREATE INDEX idx_22_p3 ON tb2_p3 USING BTREE (c_timestamp timestamp_ops);
CREATE INDEX idx_22_p4 ON tb2_p4 USING BTREE (c_timestamp timestamp_ops);
CREATE INDEX idx_23_p1 ON tb2_p1 USING BTREE (c_numeric numeric_ops);
CREATE INDEX idx_23_p2 ON tb2_p2 USING BTREE (c_numeric numeric_ops);
CREATE INDEX idx_23_p3 ON tb2_p3 USING BTREE (c_numeric numeric_ops);
CREATE INDEX idx_23_p4 ON tb2_p4 USING BTREE (c_numeric numeric_ops);
CREATE INDEX idx_24_p1 ON tb2_p1 USING BTREE (c_varchar varchar_ops);
CREATE INDEX idx_24_p2 ON tb2_p2 USING BTREE (c_varchar varchar_ops);
CREATE INDEX idx_24_p3 ON tb2_p3 USING BTREE (c_varchar varchar_ops);
CREATE INDEX idx_24_p4 ON tb2_p4 USING BTREE (c_varchar varchar_ops);
CREATE INDEX idx_25_p1 ON tb2_p1 USING BTREE (c_bytea bytea_ops);
CREATE INDEX idx_25_p2 ON tb2_p2 USING BTREE (c_bytea bytea_ops);
CREATE INDEX idx_25_p3 ON tb2_p3 USING BTREE (c_bytea bytea_ops);
CREATE INDEX idx_25_p4 ON tb2_p4 USING BTREE (c_bytea bytea_ops);
CREATE INDEX idx_26_p1 ON tb2_p1 USING BTREE (c_bool bool_ops);
CREATE INDEX idx_26_p2 ON tb2_p2 USING BTREE (c_bool bool_ops);
CREATE INDEX idx_26_p3 ON tb2_p3 USING BTREE (c_bool bool_ops);
CREATE INDEX idx_26_p4 ON tb2_p4 USING BTREE (c_bool bool_ops);
CREATE INDEX idx_27_p1 ON tb2_p1 USING BTREE (c_money money_ops);
CREATE INDEX idx_27_p2 ON tb2_p2 USING BTREE (c_money money_ops);
CREATE INDEX idx_27_p3 ON tb2_p3 USING BTREE (c_money money_ops);
CREATE INDEX idx_27_p4 ON tb2_p4 USING BTREE (c_money money_ops);
CREATE INDEX idx_29_p1 ON tb2_p1 USING BTREE (c_inet inet_ops);
CREATE INDEX idx_29_p2 ON tb2_p2 USING BTREE (c_inet inet_ops);
CREATE INDEX idx_29_p3 ON tb2_p3 USING BTREE (c_inet inet_ops);
CREATE INDEX idx_29_p4 ON tb2_p4 USING BTREE (c_inet inet_ops);

--清理环境
DROP TABLE if EXISTS tb2 CASCADE;