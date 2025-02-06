--@owner:huangwei
-- @testpoint: 分区,INSERT数据,间隔为1day,对边界值进行测试

drop table if exists table1;

create table table1( 
col_1 smallint,
col_2 char(30),
col_3 int,
col_4 timestamp without time zone not null,
col_5 boolean,
col_6 nchar(30),
col_7 float
)
partition by range (col_4);
CREATE TABLE table1_p1 PARTITION OF table1
    FOR VALUES FROM ('2020-01-01') TO ('2020-01-02');

-- ERROR: no partition of relation "table1" found for row
insert into table1 values (1,'aaa',1,'2019-12-31 23:59:59',true,'aaa',1.1);

--ok
insert into table1 values (2,'bbb',2,'2020-01-01 00:00:00',false,'bbb',2.2);
insert into table1 values (4,'ddd',4,'2020-01-01 23:59:59',false,'ddd',4.4);

-- ERROR: no partition of relation "table1" found for row
insert into table1 values (7,'eee',7,'2020-01-02 23:59:59',true,'eee',5.5);
insert into table1 values (8,'eee',8,'2020-01-09 00:00:00',true,'eee',5.5);
insert into table1 values (6,'fff',6,'2020-01-05 12:00:00',false,'fff',6.6);
insert into table1 values (3,'ccc',3,'2020-01-03 00:00:01',true,'ccc',3.3);

SELECT c.relname AS partition_name
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
WHERE p.relname = 'table1'
ORDER BY c.relname;

select * from table1 partition (table1_p1)order by col_4;
select * from table1 partition (sys_p1)order by col_4;
select * from table1 partition (sys_p2)order by col_4;
select * from table1 partition (sys_p3)order by col_4;
select * from table1 partition (sys_p4)order by col_4;
select * from table1 partition (sys_p5)order by col_4;

update table1 set col_4='2019-12-31 23:59:59' where col_1=6;
update table1 set col_4='2020-01-01 00:00:00' where col_1=7;
update table1 set col_4='2020-01-09 23:59:59' where col_1=8;

-- ERROR: no partition of relation "table1" found for row
update table1 set col_4='2020-01-09 00:00:00' where col_1=4;

SELECT c.relname AS partition_name
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
WHERE p.relname = 'table1'
ORDER BY c.relname;

select * from table1 partition (table1_p1)order by col_4;
select * from table1 partition (sys_p1)order by col_4;
select * from table1 partition (sys_p2)order by col_4;
select * from table1 partition (sys_p3)order by col_4;
select * from table1 partition (sys_p4)order by col_4;
select * from table1 partition (sys_p5)order by col_4;

drop table if exists table1;