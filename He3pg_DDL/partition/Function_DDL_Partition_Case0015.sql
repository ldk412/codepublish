-- @owner: guochongtao
-- @testpoint: 范围分区全部数据类型，测试多个单列索引insert数据的analyze功能

drop table if exists PARTITION_RANGE018;
create table PARTITION_RANGE018(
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

CREATE TABLE PARTITION_RANGE018_part01 PARTITION OF PARTITION_RANGE018
FOR VALUES FROM (MINVALUE) TO ('2008-07-1 00:00:00');

CREATE TABLE PARTITION_RANGE018_part02 PARTITION OF PARTITION_RANGE018
FOR VALUES FROM ('2008-07-1 00:00:00') TO ('2008-08-1 00:00:00');

CREATE TABLE PARTITION_RANGE018_part03 PARTITION OF PARTITION_RANGE018
FOR VALUES FROM ('2008-08-1 00:00:00') TO ('2008-09-1 00:00:00');

CREATE TABLE PARTITION_RANGE018_part04 PARTITION OF PARTITION_RANGE018
FOR VALUES FROM ('2008-09-1 00:00:00') TO (MAXVALUE);

create index index_PARTITION_RANGE0181 on PARTITION_RANGE018(field1);
create index index_PARTITION_RANGE0182 on PARTITION_RANGE018(field7);
create index index_PARTITION_RANGE0184 on PARTITION_RANGE018(field12);
create index index_PARTITION_RANGE0185 on PARTITION_RANGE018(field17);
create index index_PARTITION_RANGE0186 on PARTITION_RANGE018(field18);
Do $$
declare
i int:=0;
begin
  loop
    i:=i+1;
insert into PARTITION_RANGE018  values(256,10000000,123.3212,123456.123,123456,'dnf','957',
'简自豪',lpad('345abc',50,'abc'),'1231321231',null,'2008-09-11 00:00:00',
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
insert into PARTITION_RANGE018  values(256,10000000,123.3212,123456.123,123456,'dnf','957',
'简自豪',lpad('345abc',50,'abc'),'123156125121',null,'2008-08-11 00:00:00',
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
insert into PARTITION_RANGE018  values(256,10000000,123.3212,123456.123,123456,'dnf','957',
'简自豪',lpad('345abc',50,'abc'),'1321612312',null,'2008-07-11 00:00:00',
'2012-11-11 00:00:00',interval '2' day,'2016-12-11 00:00:00','2011-12-11 00:00:00','true',null);
exit when i= 1000;
  end loop;
  raise info'111';
end $$;
/

insert into PARTITION_RANGE018  values(256,10000000,123.3212,123456.123,123456,'dnf','957',
'简自豪',lpad('345abc',50,'abc'),'010101001011',null,'2008-09-11 00:00:00',
'2012-11-11 00:00:00',interval '2' day,'2016-12-11 00:00:00','2011-12-11 00:00:00','true',null);
analyze verbose  PARTITION_RANGE018 ;
drop table if exists PARTITION_RANGE018;