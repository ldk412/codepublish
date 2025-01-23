-- @owner: guochongtao
-- @testpoint: 范围分区表，分区键数据类型长度超过2000的测试

drop table if exists partition_range00021;
create table partition_range00021(
field1   integer,
field2   bigint,
field3   real,
field4   decimal(10,2),
field5   numeric(38),
field6   char(10),
field7   varchar(2001),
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
)partition by range(field7);

CREATE TABLE partition_range00021_part01 PARTITION OF partition_range00021
FOR VALUES FROM (MINVALUE) TO ('a');

CREATE TABLE partition_range00021_part02 PARTITION OF partition_range00021
FOR VALUES FROM ('a') TO ('d');                  

CREATE TABLE partition_range00021_part03 PARTITION OF partition_range00021
FOR VALUES FROM ('d') TO (MAXVALUE); 
drop table partition_range00021;