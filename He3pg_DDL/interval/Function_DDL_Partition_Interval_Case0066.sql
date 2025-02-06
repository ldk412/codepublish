--@owner:huangwei
-- @testpoint: interval分区,INSERT数据,间隔为2 years,对边界值进行测试

drop table if exists table1;

create table table1( 
col_1 smallint,
col_2 char(30),
col_3 int,
col_4 date not null,
col_5 boolean,
col_6 nchar(30),
col_7 float
)
partition by range (col_4);

CREATE TABLE table1_p1 PARTITION OF table1
    FOR VALUES FROM ('2018-02-28') TO ('2020-02-29');

--ok
insert into table1 values (1,'aaa',1,'2019-02-28',true,'aaa',1.1);
insert into table1 values (2,'bbb',2,'2020-02-28',false,'bbb',2.2);

--ERROR: no partition of relation "table1" found for row
insert into table1 values (3,'ccc',3,'2020-02-29',true,'ccc',3.3);
insert into table1 values (4,'ddd',4,'2021-02-28',false,'ddd',4.4);
insert into table1 values (5,'eee',5,'2022-02-28',true,'eee',5.5);
insert into table1 values (6,'fff',6,'2023-02-28',false,'fff',6.6);
insert into table1 values (7,'fff',7,'2024-02-29',false,'fff',6.6);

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

--ERROR: no partition of relation "table1" found for row
update table1 set col_4='2020-02-29' where col_4='2019-02-28';
update table1 set col_4='2020-02-29' where col_4='2020-02-28';
update table1 set col_4='2021-02-28' where col_4='2022-02-28';
update table1 set col_4='2024-02-29' where col_4='2023-02-28';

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

drop table if exists table1;