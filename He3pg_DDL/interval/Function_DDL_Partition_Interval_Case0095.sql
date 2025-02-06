--@owner:huangwei
-- @testpoint: interval分区,ALTER TABLE MOVE PARTITION 将指定值所在分区移动至自定义表空间

drop table if exists my_ptb1;
drop tablespace if exists mytsp3;

--ERROR: he3pg is not support user define tablespace yet
CREATE TABLESPACE mytsp3 LOCATION '/path/to/mytsp3';


create table my_ptb1(
col_1 smallint,
col_2 char(30),
col_3 int,
col_4 date,
col_5 boolean,
col_6 nchar(30),
col_7 float
)
partition by range (col_4);
CREATE TABLE my_ptb1_p1 PARTITION OF my_ptb1
    FOR VALUES FROM (MINVALUE) TO ('2020-03-01');

CREATE TABLE my_ptb1_p2 PARTITION OF my_ptb1
    FOR VALUES FROM ('2020-03-01') TO ('2020-06-01');

insert into my_ptb1 values (1,'aaa',1,'2020-02-23',true,'aaa',1.1);
insert into my_ptb1 values (2,'bbb',2,'2020-03-23',false,'bbb',2.2);
insert into my_ptb1 values (3,'ccc',3,'2020-04-23',true,'ccc',3.3);
insert into my_ptb1 values (4,'ddd',4,'2020-05-23',false,'ddd',4.4);

SELECT c.relname AS partition_name
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
WHERE p.relname = 'my_ptb1'
ORDER BY c.relname;


--ERROR: syntax error at or near "move"
alter table my_ptb1 move partition for ('2020-03-01') tablespace mytsp3;
alter table my_ptb1 move partition for ('2020-04-01') tablespace mytsp3;
alter table my_ptb1 move partition for ('2020-05-01') tablespace mytsp3;

SELECT c.relname AS partition_name
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
WHERE p.relname = 'my_ptb1'
ORDER BY c.relname;

drop table if exists my_ptb1;
drop tablespace if exists mytsp3;