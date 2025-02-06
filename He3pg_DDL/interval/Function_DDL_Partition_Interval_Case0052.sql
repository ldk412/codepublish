--@owner:huangwei
-- @testpoint: interval分区,创建分区表索引：GLOBAL索引

drop index if exists global_idx_3;
drop index if exists global_idx_4;
drop table if exists table1;

create table table1(
col_1 smallint,
col_2 char(30),
col_3 int,
col_4 date,
col_5 boolean,
col_6 nchar(30),
col_7 float
)
partition by range (col_4);
CREATE TABLE partition_table_001_p1 PARTITION OF table1
    FOR VALUES FROM ('2020-01-01') TO ('2020-02-28');
CREATE TABLE partition_table_001_p2 PARTITION OF table1
    FOR VALUES FROM ('2020-03-01') TO ('2020-03-31');
CREATE TABLE partition_table_001_p3 PARTITION OF table1
    FOR VALUES FROM ('2020-04-01') TO ('2020-04-30');


--创建global分区索引
--ERROR: syntax error at or near "global"
create index global_idx_3 on table1(col_3) global;

--不指定关键字，默认创建global分区索引
create index global_idx_4 on table1(col_4);

drop index if exists global_idx_3;
drop index if exists global_idx_4;
drop table if exists table1;