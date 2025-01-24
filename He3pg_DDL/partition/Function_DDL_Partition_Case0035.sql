-- @owner: guochongtao
-- @testpoint: 范围分区全部数据类型，测试多列索引空表的analyze功能

drop table if exists partition_range002;
create table partition_range002(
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

CREATE TABLE partition_range002_part01 PARTITION OF partition_range002
FOR VALUES FROM (MINVALUE) TO ('2008-07-1 00:00:00');

CREATE TABLE partition_range002_part02 PARTITION OF partition_range002
FOR VALUES FROM ('2008-07-1 00:00:00') TO ('2008-08-1 00:00:00');

CREATE TABLE partition_range002_part03 PARTITION OF partition_range002
FOR VALUES FROM ('2008-08-1 00:00:00') TO ('2008-09-1 00:00:00');

CREATE TABLE partition_range002_part04 PARTITION OF partition_range002
FOR VALUES FROM ('2008-09-1 00:00:00') TO (MAXVALUE);

create index index_partition_range002 on partition_range002(field1,field7,field11,field12,field17);
create index index_partition_range0021 on partition_range002(field10);
create index index_partition_range0022 on partition_range002(field18,field11);

analyze verbose  partition_range002 ;
drop table if exists partition_range002;