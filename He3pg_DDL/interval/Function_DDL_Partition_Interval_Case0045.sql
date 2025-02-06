--@owner:huangwei
-- @testpoint: 分区,某分区指定的表空间空间不足，再插入数据到该分区时合理报错

drop table if exists table1;
drop tablespace if exists tsp1;

--expect:不支持maxsize,ERROR: syntax error at or near "maxsize"
create tablespace tsp1  location 'partition_table_space/tsp1' maxsize '5k';

create table table1( 
col_1 smallint,
col_2 char(30),
col_3 int,
col_4 date,
col_5 boolean, 
col_6 nchar(30),
col_7 float
)
partition by range (col_4);

CREATE TABLE table1_p1 PARTITION OF table1
    FOR VALUES FROM ('2025-01-01') TO ('2025-02-28');
CREATE TABLE table1_p2 PARTITION OF table1
    FOR VALUES FROM ('2025-03-01') TO ('2025-03-31');
CREATE TABLE table1_p3 PARTITION OF table1
    FOR VALUES FROM ('2025-04-01') TO ('2025-04-30');

select relname, parttype, partstrategy, boundaries from pg_partition
where parentid = (select oid from pg_class where relname = 'table1')
order by relname;

select relname, boundaries, spcname from pg_partition p join pg_tablespace t on p.reltablespace=t.oid 
where p.parentid = (select oid from pg_class where relname = 'table1') order by relname;

insert into table1 values (1,'aaa',1,'2020-02-23',true,'aaa',1.1);

drop table if exists table1;
drop tablespace if exists tsp1;