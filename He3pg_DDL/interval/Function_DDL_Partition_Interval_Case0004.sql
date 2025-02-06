--@owner:huangwei
-- @testpoint: 分区名字不符合标识符规范，合理报错

drop table if exists partition_table;

create table partition_table(
col_1 smallint,
col_2 char(30),
col_3 int,
col_4 date not null,
col_5 boolean,
col_6 nchar(30),
col_7 float
)
partition by range (col_4);

--创建分区
--expect:合理报错，ERROR: syntax error at or near "-"
CREATE TABLE partition-table PARTITION OF partition_table FOR VALUES FROM ('2025-01-01') TO ('2025-02-28');

--expect:合理报错，ERROR: trailing junk after numeric literal at or near "001_"
CREATE TABLE 001_partition_table PARTITION OF partition_table FOR VALUES FROM ('2025-01-01') TO ('2025-02-28');


--expect:合理报错，ERROR: syntax error at or near "&^%"
CREATE TABLE partition_table&^% PARTITION OF partition_table FOR VALUES FROM ('2025-01-01') TO ('2025-02-28');

DROP TABLE partition_table;