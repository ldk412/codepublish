-- @testpoint: insert组合数据类型，float,real,smallint类型
-- @owner: fanfada

--建表，包含基本数据类型
drop table if exists tbl_hash;
create table tbl_hash(
col_int int,
col_integer integer,
col_smallint smallint default '7',
col_bigint bigint not null default '3',
col_real real,
col_float float,
col_decimal decimal,
col_numeric1 numeric,
col_numeric2 numeric(38),
col_numeric5 numeric(38,7),
col_char1 char(100),
col_char2 char(8000),
col_varchar_1 varchar(100),
col_varchar_2 varchar(8000) default 'aaaabbbb',
col_text text,
col_raw1 bytea,
col_date date not null default '2018-01-07 08:08:08',
col_timestamp1 timestamp,
col_timestamp2 timestamp(6),
col_bool bool,
col_boolean boolean,
col_interval1 INTERVAL YEAR TO MONTH,
col_interval2 INTERVAL DAY TO SECOND
);
--创建唯一索引
drop index if exists idx_tbl_hash_4;
create unique index idx_tbl_hash_4 on tbl_hash(col_float,col_real,col_smallint);
--插入数据，结合union
INSERT INTO tbl_hash (col_float, col_real, col_smallint)
SELECT 1.11111111, 1.2222222, 32767
UNION ALL
SELECT 1.11111112, 1.2222222, 32767
UNION ALL
SELECT 1.11111113, 1.2222222, 32767
UNION ALL
SELECT 1.11111114, 1.2222222, 32767
UNION ALL
SELECT NULL, 1.2222225, 32767
UNION ALL
SELECT NULL, 1.2222226, 32767
ORDER BY 1, 2, 3 NULLS FIRST;

--查询
select * from tbl_hash;
--删除表
drop table if exists tbl_hash cascade;
