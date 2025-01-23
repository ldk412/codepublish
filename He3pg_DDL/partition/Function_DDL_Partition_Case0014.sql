-- @owner: guochongtao
-- @testpoint: 范围分区全部数据类型，测试多个单列索引update数据的analyze功能

drop table if exists PARTITION_RANGE019;
create table PARTITION_RANGE019(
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
)partition by range(field12);

CREATE TABLE PARTITION_RANGE019_part01 PARTITION OF PARTITION_RANGE019
FOR VALUES FROM (MINVALUE) TO ('2008-07-1 00:00:00');

CREATE TABLE PARTITION_RANGE019_part02 PARTITION OF PARTITION_RANGE019
FOR VALUES FROM ('2008-07-1 00:00:00') TO ('2008-08-1 00:00:00');

CREATE TABLE PARTITION_RANGE019_part03 PARTITION OF PARTITION_RANGE019
FOR VALUES FROM ('2008-08-1 00:00:00') TO ('2008-09-1 00:00:00');

CREATE TABLE PARTITION_RANGE019_part04 PARTITION OF PARTITION_RANGE019
FOR VALUES FROM ('2008-09-1 00:00:00') TO (MAXVALUE);

create index index_PARTITION_RANGE0191 on PARTITION_RANGE019(field1);
create index index_PARTITION_RANGE0192 on PARTITION_RANGE019(field7);
create index index_PARTITION_RANGE0194 on PARTITION_RANGE019(field12);
create index index_PARTITION_RANGE0195 on PARTITION_RANGE019(field17);
create index index_PARTITION_RANGE0196 on PARTITION_RANGE019(field18);

Do $$
declare
i int:=0;
begin
  loop
    i:=i+1;
insert into PARTITION_RANGE019  values(256,10000000,123.3212,123456.123,123456,'dnf','957',
'简自豪',lpad('345abc',50,'abc'),'1321321121',null,'2008-09-11 00:00:00',
'2012-11-11 00:00:00',interval '2' day,'2016-12-11 00:00:00','2011-12-11 00:00:00','true',null);
exit when i= 100;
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
insert into PARTITION_RANGE019  values(256,10000000,123.3212,123456.123,123456,'dnf','957',
'简自豪',lpad('345abc',50,'abc'),'123151152',null,'2008-08-11 00:00:00',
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
insert into PARTITION_RANGE019  values(256,10000000,123.3212,123456.123,123456,'dnf','957',
'简自豪',lpad('345abc',50,'abc'),'132131012',null,'2008-07-11 00:00:00',
'2012-11-11 00:00:00',interval '2' day,'2016-12-11 00:00:00','2011-12-11 00:00:00','true',null);
exit when i= 1000;
  end loop;
  raise info'111';
end $$;
/

UPDATE PARTITION_RANGE019 SET  field7='ABC ' where  field1=256; 
analyze verbose  PARTITION_RANGE019;
drop table if exists PARTITION_RANGE019;