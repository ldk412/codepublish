--@owner:huangwei
-- @testpoint: 分区,预定义分区指定的表空间不在STORE IN列表中,自动扩展分区使用STORE IN中定义的表空间

drop table if exists table1;
drop tablespace if exists tsp1;
drop tablespace if exists tsp2;
drop tablespace if exists tsp3;
drop tablespace if exists tsp4;
drop tablespace if exists tsp5;
drop tablespace if exists tsp6;

--ERROR: he3pg is not support user define tablespace yet
create tablespace tsp1  location 'partition_table_space/tsp1' ;
create tablespace tsp2  location 'partition_table_space/tsp2' ;
create tablespace tsp3  location 'partition_table_space/tsp3' ;
create tablespace tsp4  location 'partition_table_space/tsp4' ;
create tablespace tsp5  location 'partition_table_space/tsp5' ;
create tablespace tsp6  location 'partition_table_space/tsp6' ;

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
CREATE TABLE partition_table_001_p1 PARTITION OF table1
    FOR VALUES FROM ('2025-01-01') TO ('2025-02-28');
CREATE TABLE partition_table_001_p2 PARTITION OF table1
    FOR VALUES FROM ('2025-03-01') TO ('2025-03-31');
CREATE TABLE partition_table_001_p3 PARTITION OF table1
    FOR VALUES FROM ('2025-04-01') TO ('2025-04-30');

SELECT c.relname AS partition_name
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
WHERE p.relname = 'partition_table_001'
ORDER BY c.relname;

insert into table1 values (1,'aaa',1,'2020-02-23',true,'aaa',1.1);
insert into table1 values (2,'bbb',2,'2020-03-23',false,'bbb',2.2);
insert into table1 values (3,'ccc',3,'2020-04-23',true,'ccc',3.3);
insert into table1 values (4,'ddd',4,'2020-05-23',false,'ddd',4.4);
insert into table1 values (5,'eee',5,'2020-06-23',true,'eee',5.5);
insert into table1 values (6,'fff',6,'2020-07-23',false,'fff',6.6);

SELECT c.relname AS partition_name
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
WHERE p.relname = 'partition_table_001'
ORDER BY c.relname;

drop table if exists table1;
drop tablespace if exists tsp1;
drop tablespace if exists tsp2;
drop tablespace if exists tsp3;
drop tablespace if exists tsp4;
drop tablespace if exists tsp5;
drop tablespace if exists tsp6;