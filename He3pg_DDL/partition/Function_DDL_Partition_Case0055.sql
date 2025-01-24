-- @owner: guochongtao
-- @testpoint: 范围分区表，分区键为数值(varchar)，测试analyze收集统计信息功能

drop table if exists partition_range00011;
create table partition_range00011(
field1   integer,
field2   bigint,
field3   real, 
field4   decimal(10,2),
field5   numeric(38),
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
)partition by range(field7);

CREATE TABLE partition_range00011_part01 PARTITION OF partition_range00011
FOR VALUES FROM (MINVALUE) TO ('a');

CREATE TABLE partition_range00011_part02 PARTITION OF partition_range00011
FOR VALUES FROM ('a') TO ('d');

CREATE TABLE partition_range00011_part14 PARTITION OF partition_range00011
FOR VALUES FROM ('d') TO (MAXVALUE);

Do $$
declare
i int:=0;
begin
  loop
    i:=i+1;
insert into partition_range00011  values(256,10000000,123.3212,123456.123,12345633333333333333333333333333333333,'b','957',
'简自豪',lpad('345abc',50,'abc'),'143152151515',null,'2008-09-11 00:00:00',
'2012-11-11 00:00:00',interval '2' day,'2016-12-11 00:00:00','2011-12-11 00:00:00','true',null);
exit when i= 1000;
  end loop;
  raise info'111';
end $$;
/

analyze verbose  partition_range00011 ;
drop table if exists partition_range00011;