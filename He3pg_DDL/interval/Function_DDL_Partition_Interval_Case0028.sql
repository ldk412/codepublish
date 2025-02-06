--@owner:huangwei
-- @testpoint: 分区,创建时声明like子句,新表是分区表,指定INCLUDING RELOPTIONS，源表是列存表时合理报错

drop table if exists common_table_001;
drop table if exists partition_table_001;
drop table if exists partition_table_003;
drop table if exists partition_table_004;

-- 创建普通表作为分区表like的源表
create table common_table_001(
col_1 smallint primary key check (col_1 > 0),
col_2 char(30) default 'hey boy',
col_3 int unique,
col_4 date,
col_5 boolean,
col_6 nchar(30),
col_7 float
)with(fillfactor=10);

-- like指定including reloptions,expect:不支持INCLUDING RELOPTIONS，ERROR: syntax error at or near "reloptions"
create table partition_table_001(
like common_table_001 including reloptions)
partition by range (col_4);

CREATE TABLE partition_p1 PARTITION OF partition_table_001
    FOR VALUES FROM ('2017-01-01') TO ('2017-12-31');
CREATE TABLE partition_p2 PARTITION OF partition_table_001
    FOR VALUES FROM ('2018-01-01') TO ('2018-12-31');
CREATE TABLE partition_p3 PARTITION OF partition_table_001
    FOR VALUES FROM ('2019-01-01') TO ('2019-12-31');

-- 创建列存表作为分区表like的源表;expect:不支持列存储，合理报错
create table partition_table_003(
col_1 smallint,
col_2 char(30),
col_3 int,
col_4 date not null,
col_5 boolean,
col_6 nchar(30),
col_7 float
)with (orientation = column);

-- like指定including reloptions
create table partition_table_004(
like partition_table_003 including reloptions
)
partition by range (col_4);

CREATE TABLE partition_table_001_p1 PARTITION OF partition_table_001
    FOR VALUES FROM ('2020-01-01') TO ('2020-02-28');
CREATE TABLE partition_table_001_p2 PARTITION OF partition_table_001
    FOR VALUES FROM ('2020-03-01') TO ('2020-03-31');
CREATE TABLE partition_table_001_p3 PARTITION OF partition_table_001
    FOR VALUES FROM ('2020-04-01') TO ('2020-04-30');

drop table if exists common_table_001;
drop table if exists partition_table_001;
drop table if exists partition_table_003;
drop table if exists partition_table_004;