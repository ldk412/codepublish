-- @owner: guochongtao
-- @testpoint: 范围分区表，分区键为(BYTEA)

drop table if exists partition_range00013;
create table partition_range00013(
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
)partition by range(field10);

CREATE TABLE partition_range00013_part01 PARTITION OF partition_range00013
FOR VALUES FROM (MINVALUE) TO ('345abc');

CREATE TABLE partition_range00013_part02 PARTITION OF partition_range00013
FOR VALUES FROM ('345abc') TO ('885abc');

CREATE TABLE partition_range00013_part14 PARTITION OF partition_range00013
FOR VALUES FROM ('885abc') TO (MAXVALUE);

DROP TABLE partition_range00013;