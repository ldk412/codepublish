-- @testpoint: insert组合数据类型,字符，二进制，布尔型，违法唯一约束，合理报错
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
--创建索引并指定一列转为大写
drop index if exists idx_tbl_hash_3;
create unique index idx_tbl_hash_3 on tbl_hash(upper(col_text),col_raw1,col_char1,col_bool);
--插入数据
insert into tbl_hash(col_text,col_raw1,col_char1,col_bool) values('abccccccccccccccccccccccccccc2018-01-07 08:08:08','1111111111111000000000111','abccccccccccccccccccccccccccc',true);
--查询
select * from tbl_hash;
--再次插入同样数据，合理报错
insert into tbl_hash(col_text,col_raw1,col_char1,col_bool) values('abccccccccccccccccccccccccccc2018-01-07 08:08:08','1111111111111000000000111','abccccccccccccccccccccccccccc',true);
--删除表
drop table if exists tbl_hash cascade;
