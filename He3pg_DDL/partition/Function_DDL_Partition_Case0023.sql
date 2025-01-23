-- @owner: guochongtao
-- @testpoint: 范围分区全部数据类型，测试单列数值索引空表的analyze功能

drop table if exists PARTITION_RANGE004;
create table PARTITION_RANGE004(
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

CREATE TABLE PARTITION_RANGE004_part01 PARTITION OF PARTITION_RANGE004
FOR VALUES FROM (MINVALUE) TO ('2008-07-1 00:00:00');

CREATE TABLE PARTITION_RANGE004_part02 PARTITION OF PARTITION_RANGE004
FOR VALUES FROM ('2008-07-1 00:00:00') TO ('2008-08-1 00:00:00');

CREATE TABLE PARTITION_RANGE004_part03 PARTITION OF PARTITION_RANGE004
FOR VALUES FROM ('2008-08-1 00:00:00') TO ('2008-09-1 00:00:00');

CREATE TABLE PARTITION_RANGE004_part04 PARTITION OF PARTITION_RANGE004
FOR VALUES FROM ('2008-09-1 00:00:00') TO (MAXVALUE);

create index index_PARTITION_RANGE0041 on PARTITION_RANGE004(field1);
analyze verbose  PARTITION_RANGE004;
drop table if exists PARTITION_RANGE004;

