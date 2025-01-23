-- @testpoint: insert组合数据类型，整型和浮点型，索引顺序和插入数据的顺序不一样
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
--创建索引
drop index if exists idx_tbl_hash_5;
create unique index idx_tbl_hash_5 on tbl_hash(col_int,col_float,col_real,col_smallint);
--插入数据
INSERT INTO tbl_hash (col_int,col_float,col_smallint,col_real)
SELECT 2,1.11111111,1.2222222,444444
UNION ALL
SELECT 1,1.11111111,1.2222222,444444
UNION ALL
SELECT 3,1.11111111,1.2222222,444444
UNION ALL
SELECT 4,1.11111111,1.2222222,444444
UNION ALL
SELECT 5,null,1.2222222,444444
UNION ALL
SELECT 6,null,1.2222222,444444
UNION ALL
SELECT 7,null,null,null
UNION ALL
SELECT 8,null,null,null
UNION ALL
SELECT 9,null,null,null
ORDER BY 1, 2, 3 NULLS FIRST;

--查询表，col_smallint取整
select col_int,col_float,col_real,col_smallint from tbl_hash order by 1,2,3;
--删除表
drop table if exists tbl_hash cascade;
