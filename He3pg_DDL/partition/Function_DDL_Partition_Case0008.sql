-- @owner: guochongtao
-- @testpoint: 范围分区表，分区键为数值(TIMESTAMPTZ)，测试analyze收集统计信息功能

drop table if exists partition_range00017;
create table partition_range00017(
  field1   integer,
  field2   bigint,
  field3   real,
  field4   decimal(10,2),
  field5   NUMERIC(38),
  field6   char(10),
  field7   varchar(2000),
  field8   VARCHAR(20),
  field9   TEXT,
  field10  BYTEA,
  field11  VARCHAR(1024),
  field12  DATE,
  field13  TIMESTAMP,
  field14  INTERVAL DAY TO SECOND(4),
  field15  TIMESTAMPTZ,
  field16  TIMESTAMP,
  field17  BOOLEAN,
  field18  VARCHAR(1024)
)partition by range(field15);

CREATE TABLE partition_range00017_part01 PARTITION OF partition_range00017
FOR VALUES FROM (MINVALUE) TO ('2003-07-01 00:00:00');

CREATE TABLE partition_range00017_part02 PARTITION OF partition_range00017
FOR VALUES FROM ('2003-07-01 00:00:00') TO ('2005-08-01 00:00:00');

CREATE TABLE partition_range00017_part03 PARTITION OF partition_range00017
FOR VALUES FROM ('2005-08-01 00:00:00') TO ('2008-09-01 00:00:00');

CREATE TABLE partition_range00017_part04 PARTITION OF partition_range00017
FOR VALUES FROM ('2008-09-01 00:00:00') TO ('2009-07-01 00:00:00');

CREATE TABLE partition_range00017_part05 PARTITION OF partition_range00017
FOR VALUES FROM ('2009-07-01 00:00:00') TO ('2010-08-01 00:00:00');

CREATE TABLE partition_range00017_part06 PARTITION OF partition_range00017
FOR VALUES FROM ('2010-08-01 00:00:00') TO ('2012-08-01 00:00:00');

CREATE TABLE partition_range00017_part07 PARTITION OF partition_range00017
FOR VALUES FROM ('2012-08-01 00:00:00') TO ('2014-06-01 00:00:00');

CREATE TABLE partition_range00017_part08 PARTITION OF partition_range00017
FOR VALUES FROM ('2014-06-01 00:00:00') TO ('2015-08-01 00:00:00');

CREATE TABLE partition_range00017_part09 PARTITION OF partition_range00017
FOR VALUES FROM ('2015-08-01 00:00:00') TO ('2016-08-01 00:00:00');

CREATE TABLE partition_range00017_part10 PARTITION OF partition_range00017
FOR VALUES FROM ('2016-08-01 00:00:00') TO ('2017-05-01 00:00:00');

CREATE TABLE partition_range00017_part11 PARTITION OF partition_range00017
FOR VALUES FROM ('2017-05-01 00:00:00') TO ('2018-09-01 00:00:00');

CREATE TABLE partition_range00017_part12 PARTITION OF partition_range00017
FOR VALUES FROM ('2018-09-01 00:00:00') TO (MAXVALUE);

DO $$
DECLARE
    i INT := 0;
BEGIN
    LOOP
        i := i + 1;
        INSERT INTO partition_range00017 VALUES (
            256, 10000000, 123.3212, 123456.123, 
            12345633333333333333333333333333333333, 'b', '957', '简自豪',
            LPAD('345abc', 50, 'abc'), '13515151', NULL, '2008-09-11 00:00:00',
            '2012-11-11 00:00:00', INTERVAL '2' DAY, '2016-12-11 00:00:00', 
            '2011-12-11 00:00:00', TRUE, NULL
        );
        EXIT WHEN i = 1000;
    END LOOP;
    RAISE INFO '111';
END $$;
/

analyze verbose  partition_range00017 ;
drop table partition_range00017;