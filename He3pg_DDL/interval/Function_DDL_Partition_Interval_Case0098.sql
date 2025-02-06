--@owner:huangwei
-- @testpoint: 分区,ALTER TABLE DROP PARTITION删除指定扩展分区

drop table if exists my_ptb1;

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
select * from my_ptb1;

SELECT c.relname AS partition_name
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
WHERE p.relname = 'my_ptb1'
ORDER BY c.relname;

----不支持 ALTER TABLE DROP PARTITION 语法
alter table my_ptb1 drop partition for ('2020-05-01 00:00:00');
alter table my_ptb1 drop partition sys_p1;

--删除扩展分区
DROP TABLE my_ptb1_p2;

SELECT c.relname AS partition_name
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
WHERE p.relname = 'my_ptb1'
ORDER BY c.relname;

select * from my_ptb1;

drop table if exists my_ptb1;