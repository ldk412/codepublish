-- @owner: guochongtao
-- @testpoint: 范围分区表，增加分区，测试analyze收集统计信息功能

drop table if exists partition_range00014;
create table partition_range00014(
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

CREATE TABLE partition_range00014_part01 PARTITION OF partition_range00014
FOR VALUES FROM (MINVALUE) TO ('2003-07-1 00:00:00');

CREATE TABLE partition_range00014_part02 PARTITION OF partition_range00014
FOR VALUES FROM ('2003-07-1 00:00:00') TO ('2005-08-1 00:00:00');                

CREATE TABLE partition_range00014_part03 PARTITION OF partition_range00014
FOR VALUES FROM ('2005-08-1 00:00:00') TO ('2008-09-1 00:00:00');    

CREATE TABLE partition_range00014_part04 PARTITION OF partition_range00014
FOR VALUES FROM ('2008-09-1 00:00:00') TO ('2009-07-1 00:00:00'); 

CREATE TABLE partition_range00014_part05 PARTITION OF partition_range00014
FOR VALUES FROM ('2009-07-1 00:00:00') TO ('2010-08-1 00:00:00');    

CREATE TABLE partition_range00014_part06 PARTITION OF partition_range00014
FOR VALUES FROM ('2010-08-1 00:00:00') TO ('2012-08-1 00:00:00');  

CREATE TABLE partition_range00014_part07 PARTITION OF partition_range00014
FOR VALUES FROM ('2012-08-1 00:00:00') TO ('2014-06-1 00:00:00');    

CREATE TABLE partition_range00014_part08 PARTITION OF partition_range00014
FOR VALUES FROM ('2014-06-1 00:00:00') TO ('2015-08-1 00:00:00');    

CREATE TABLE partition_range00014_part09 PARTITION OF partition_range00014
FOR VALUES FROM ('2015-08-1 00:00:00') TO ('2016-08-1 00:00:00');  

CREATE TABLE partition_range00014_part10 PARTITION OF partition_range00014
FOR VALUES FROM ('2016-08-1 00:00:00') TO ('2017-05-1 00:00:00');    

CREATE TABLE partition_range00014_part11 PARTITION OF partition_range00014
FOR VALUES FROM ('2017-05-1 00:00:00') TO ('2018-09-1 00:00:00');  

CREATE TABLE partition_range00014_part12 PARTITION OF partition_range00014
FOR VALUES FROM ('2018-09-1 00:00:00') TO ('2019-09-1 00:00:00');  

Do $$ 
declare
i int:=0;
begin
  loop
    i:=i+1;
insert into partition_range00014  values(256,10000000,123.3212,123456.123,12345633333333333333333333333333333333,'b','957',
'简自豪',lpad('345abc',50,'abc'),'1523151515',null,'2008-09-11 00:00:00',
'2012-11-11 00:00:00',interval '2' day,'2016-12-11 00:00:00','2011-12-11 00:00:00','true',null);
exit when i= 1000;
  end loop;
  raise info'111';
end $$;
/

CREATE TABLE partition_range00014_part15 PARTITION OF partition_range00014
FOR VALUES FROM ('2019-09-01') TO (MAXVALUE);

analyze verbose  partition_range00014 ;
drop table if exists partition_range00014;
