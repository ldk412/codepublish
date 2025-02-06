--@owner:huangwei
-- @testpoint: interval分区,不支持全局临时表，合理报错


drop table if exists partiton_table_001;

create global temporary table partiton_table_001(
col_1 smallint,
col_2 char(30),
col_3 int,
col_4 date not null,
col_5 boolean,
col_6 nchar(30),
col_7 float
)
partition by range (col_4);

--ERROR: cannot create a permanent relation as partition of temporary relation "partiton_table_001"
CREATE TABLE partition_table_001_p1 PARTITION OF partiton_table_001
    FOR VALUES FROM ('2020-01-01') TO ('2020-02-28');
CREATE TABLE partition_table_001_p2 PARTITION OF partiton_table_001
    FOR VALUES FROM ('2020-03-01') TO ('2020-03-31');
CREATE TABLE partition_table_001_p3 PARTITION OF partiton_table_001
    FOR VALUES FROM ('2020-04-01') TO ('2020-04-30');
