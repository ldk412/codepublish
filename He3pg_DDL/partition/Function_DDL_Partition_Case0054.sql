-- @owner: guochongtao
-- @testpoint: 范围分区表，分区键为数值(bigint)，测试analyze收集统计信息功能

drop table if exists partition_range00006;
create table partition_range00006(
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
)partition by range(field2);

CREATE TABLE partition_range00006_part01 PARTITION OF partition_range00006
FOR VALUES FROM (MINVALUE) TO (10);

CREATE TABLE partition_range00006_part02 PARTITION OF partition_range00006
FOR VALUES FROM (10) TO (100);

CREATE TABLE partition_range00006_part03 PARTITION OF partition_range00006
FOR VALUES FROM (100) TO (150);

CREATE TABLE partition_range00006_part04 PARTITION OF partition_range00006
FOR VALUES FROM (150) TO (200);

CREATE TABLE partition_range00006_part05 PARTITION OF partition_range00006
FOR VALUES FROM (200) TO (300);

CREATE TABLE partition_range00006_part06 PARTITION OF partition_range00006
FOR VALUES FROM (300) TO (600);

CREATE TABLE partition_range00006_part07 PARTITION OF partition_range00006
FOR VALUES FROM (600) TO (800);

CREATE TABLE partition_range00006_part08 PARTITION OF partition_range00006
FOR VALUES FROM (800) TO (1000);

CREATE TABLE partition_range00006_part09 PARTITION OF partition_range00006
FOR VALUES FROM (1000) TO (3000);

CREATE TABLE partition_range00006_part10 PARTITION OF partition_range00006
FOR VALUES FROM (3000) TO (4000);

CREATE TABLE partition_range00006_part11 PARTITION OF partition_range00006
FOR VALUES FROM (4000) TO (5000);

CREATE TABLE partition_range00006_part12 PARTITION OF partition_range00006
FOR VALUES FROM (5000) TO (6000);

CREATE TABLE partition_range00006_part13 PARTITION OF partition_range00006
FOR VALUES FROM (6000) TO (7000);

CREATE TABLE partition_range00006_part14 PARTITION OF partition_range00006
FOR VALUES FROM (7000) TO (MAXVALUE);

create index index_PARTITION_RANGE011 on partition_range00006(field1);
create index index_PARTITION_RANGE012 on partition_range00006(field7);
create index index_PARTITION_RANGE013 on partition_range00006(field10);
create index index_PARTITION_RANGE014 on partition_range00006(field12);
create index index_PARTITION_RANGE015 on partition_range00006(field17);
create index index_PARTITION_RANGE016 on partition_range00006(field18);

Do $$
declare
i int:=0;
begin
  loop
    i:=i+1;
insert into partition_range00006  values(256,10000000,123.3212,123456.123,123456,'dnf','957',
'简自豪',lpad('345abc',50,'abc'),'1351515151',null,'2008-09-11 00:00:00',
'2012-11-11 00:00:00',interval '2' day,'2016-12-11 00:00:00','2011-12-11 00:00:00','true',null);
exit when i= 1000;
  end loop;
  raise info'111';
end $$;
/

analyze verbose  partition_range00006 ;
drop table if exists partition_range00006;