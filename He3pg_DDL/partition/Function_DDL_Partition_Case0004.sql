-- @owner: guochongtao
-- @testpoint: 范围分区表，分区键为(text)

drop table if exists partition_range00012;
create table partition_range00012(
    field1   integer,
    field2   bigint,
    field3   real,
    field4   decimal(10,2),
    field5   numeric(38),
    field6   char(10),
    field7   varchar(2000),
    field8   varchar(20),
    field9   TEXT,
    field11  varchar(1024),
    field12 date,
    field13 timestamp,
    field14 INTERVAL DAY TO SECOND(4),
    field15 TIMESTAMPTZ,
    field16 timestamp,
    field17 boolean,
    field18  varchar(1024)
)partition by range (field9);

CREATE TABLE partition_range00012_part01 PARTITION OF partition_range00012
FOR VALUES FROM (MINVALUE) TO ('abc');

CREATE TABLE partition_range00012_part02 PARTITION OF partition_range00012
FOR VALUES FROM ('abc') TO ('def');

CREATE TABLE partition_range00012_part14 PARTITION OF partition_range00012
FOR VALUES FROM ('def') TO (MAXVALUE);

drop table if exists partition_range00012;
