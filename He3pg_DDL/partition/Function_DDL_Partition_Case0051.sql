-- @owner: guochongtao
-- @testpoint: 范围分区全部数据类型，测试局部索引,update数据表的analyze功能

drop table if exists partition_range036;
create table partition_range036(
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

CREATE TABLE partition_range036_part01 PARTITION OF partition_range036
FOR VALUES FROM (MINVALUE) TO ('2008-07-1 00:00:00');

CREATE TABLE partition_range036_part02 PARTITION OF partition_range036
FOR VALUES FROM ('2008-07-1 00:00:00') TO ('2008-08-1 00:00:00');

CREATE TABLE partition_range036_part03 PARTITION OF partition_range036
FOR VALUES FROM ('2008-08-1 00:00:00') TO ('2008-09-1 00:00:00');

CREATE TABLE partition_range036_part04 PARTITION OF partition_range036
FOR VALUES FROM ('2008-09-1 00:00:00') TO (MAXVALUE);

create index index_partition_range036  on partition_range036(field1,field7,field11,field12,field17);---多列局部索引
create index index_partition_range0361 on partition_range036(field18,field11);---多列局部索引
create index index_partition_range0362 on partition_range036(field5);

Do $$
declare
i int:=0;
begin
  loop
    i:=i+1;
insert into partition_range036  values(256,10000000,123.3212,123456.123,123456,'dnf','957',
'简自豪',lpad('345abc',50,'abc'),'153156151515',null,'2008-08-11 00:00:00',
'2012-11-11 00:00:00',interval '2' day,'2016-12-11 00:00:00','2011-12-11 00:00:00','true',null);
exit when i= 1000;
  end loop;
  raise info'111';
end $$;
/

Do $$
declare
i int:=0;
begin
  loop
    i:=i+1;
insert into partition_range036  values(256,10000000,123.3212,123456.123,123456,'dnf','957',
'简自豪',lpad('345abc',50,'abc'),'4131561511',null,'2008-07-11 00:00:00',
'2012-11-11 00:00:00',interval '2' day,'2016-12-11 00:00:00','2011-12-11 00:00:00','true',null);
exit when i= 1000;
  end loop;
  raise info'111';
end $$;
/

UPDATE partition_range036 SET  field7='ABC ' where  field1=256; 
analyze verbose  partition_range036 ;
drop table if exists partition_range036;