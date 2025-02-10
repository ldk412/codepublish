
-- @testpoint: 分区表使用数据类型为jsonb的列创建主外键
-- @owner: yuchen

-- 分区表创建主键:分区键为主键，分区键数据类型为jsonb
drop table if exists tab1252;
create table tab1252(
col_1 smallint,
col_2 jsonb primary key,
col_3 int,
col_4 date not null,
col_5 jsonb
)
partition by range (col_2);

-- 分区表创建主键:分区键为主键，分区键数据类型不为jsonb
drop table if exists tab1253;
create table tab1253(
col_1 smallint,
col_2 jsonb,
col_3 int primary key,
col_4 date not null,
col_5 jsonb
)
partition by range (col_3);

--清理数据

drop table if exists tab1251 cascade;
drop table if exists tab1252 cascade;
drop table if exists tab1253 cascade;
drop table if exists tab1254 cascade;
drop table if exists tab1255 cascade;
