-- @owner: guochongtao
-- @testpoint: 范围分区表，分区键为数值(boolean)

drop table if exists partition_range00018;
create table partition_range00018(
    field1   integer,
    field2   bigint,
    field3   real,
    field4   decimal(10,2),
    field5   NUMERIC(38),
    field6   char(10),
    field7   varchar(2000),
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
)partition by range(field17);

CREATE TABLE partition_range00018_part01 PARTITION OF partition_range00018
FOR VALUES FROM (MINVALUE) TO (false);

CREATE TABLE partition_range00018_part02 PARTITION OF partition_range00018
FOR VALUES FROM (false) TO (true);                  

CREATE TABLE partition_range00018_part03 PARTITION OF partition_range00018
FOR VALUES FROM (true) TO (MAXVALUE); 

DROP TABLE partition_range00018;