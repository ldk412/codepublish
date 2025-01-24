-- @owner: guochongtao
-- @testpoint: 范围分区全部数据类型，测试单列函数索引空表的analyze功能

drop table if exists partition_range039;
create table partition_range039(
field1   integer,
field2   bigint,
field3   real, 
field4   decimal(10,2),
field5   numeric(6),
field6   char(10),
field7   varchar(10),
field8   varchar(20),
field9   TEXT,
field10  BYTEA,
field11  varchar(1024),
field12 date,
field13 timestamp,
field14 INTERVAL DAY TO SECOND(4),
field15 TIMESTAMPTZ,
field16 timestamp,
field17 boolean,
field18  varchar(1024)
)partition by range(field12);

CREATE TABLE partition_range039_part01 PARTITION OF partition_range039
FOR VALUES FROM (MINVALUE) TO ('2008-07-1 00:00:00');

CREATE TABLE partition_range039_part02 PARTITION OF partition_range039
FOR VALUES FROM ('2008-07-1 00:00:00') TO ('2008-08-1 00:00:00');

CREATE TABLE partition_range039_part03 PARTITION OF partition_range039
FOR VALUES FROM ('2008-08-1 00:00:00') TO ('2008-09-1 00:00:00');

CREATE TABLE partition_range039_part04 PARTITION OF partition_range039
FOR VALUES FROM ('2008-09-1 00:00:00') TO (MAXVALUE);

create index index_partition_range0391 on partition_range039(sin(field1));
create index index_partition_range0392 on partition_range039(sin(field1)); 
create index index_partition_range0393 on partition_range039(sin(field5));
analyze verbose  partition_range039 ;  --12月份只支持此命令
drop table if exists partition_range039;