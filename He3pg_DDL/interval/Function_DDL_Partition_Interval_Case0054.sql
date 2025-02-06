--@owner:huangwei
-- @testpoint: 分区,创建分区表索引：GLOBAL索引,不支持表达式索引，合理报错

drop index if exists pt_idx_001;
drop table if exists table1;

create table table1(
col_1 smallint,
col_2 char(30),
col_3 int,
col_4 date not null,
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

-- 分区表GLOBAL索引，表达式索引
--ERROR: syntax error at or near "global"
create index pt_idx_001 on table1(substr(col_4,4 ,1)) global;

drop index if exists pt_idx_001;
drop table if exists table1;