--@owner:huangwei
-- @testpoint: 分区,分区方式已存在语法校验，合理报错

drop table if exists partition_table_001;

-- 未遵循：每个分区都需要指定一个上边界。
create table partition_table_001(
col_1 smallint check (col_1 > 0),
col_2 char(30) default 'hey boy',
col_3 int,
col_4 date primary key,
col_5 boolean,
col_6 nchar(30),
col_7 float
)partition by range (col_4);

CREATE TABLE partition_p1 PARTITION OF partition_table_001
    FOR VALUES FROM ('2017-01-01') TO ('2017-12-31');
--ERROR: relation "partition_p1" already exists
CREATE TABLE partition_p1 PARTITION OF partition_table_001
    FOR VALUES FROM ('2017-01-01') TO ('2017-12-31');
CREATE TABLE partition_p1 PARTITION OF partition_table_001
    FOR VALUES FROM ('2017-01-01') TO ('2017-12-31');