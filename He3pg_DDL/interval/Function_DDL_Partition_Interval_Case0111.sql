--@owner:huangwei
-- @testpoint: 分区,EXCHANGE PARTITION普通表中的数据不满足指定分区的分区键范围，指定WITH VALIDATION VERBOSE

drop table if exists tb_c;
drop table if exists tb_p;
drop tablespace if exists tsp_1;
drop tablespace if exists tsp_2;

--ERROR: he3pg is not support user define tablespace yet
create tablespace tsp_1  location 'partition_table_space/tsp_1';
create tablespace tsp_2  location 'partition_table_space/tsp_2';

create table tb_p(c1 smallint,c2 char(30),c3 int,
c4 date not null,c5 boolean,c6 nchar(30),c7 float)
partition by range (c4);

CREATE TABLE tb_p_p1 PARTITION OF tb_p
    FOR VALUES FROM (MINVALUE) TO ('2020-01-01');

--ERROR: tablespace "tsp_2" does not exist
create table tb_c(c1 smallint,c2 char(30),
c3 int,c4 date not null,c5 boolean,c6 nchar(30),
c7 float)tablespace tsp_2;

-- tb_p插入数据
insert into tb_p values (1,'aaa',1,'2019-12-31',true,'aaa',1.1);

--ERROR: no partition of relation "tb_p" found for row
insert into tb_p values (2,'bbb',2,'2020-01-01',false,'bbb',2.2);
insert into tb_p values (3,'ccc',3,'2020-02-01',true,'ccc',3.3);
insert into tb_p values (4,'ddd',4,'2020-03-01',false,'ddd',4.4);
insert into tb_p values (5,'eee',5,'2020-04-01',true,'eee',5.5);

-- tb_c插入数据
--ERROR: relation "tb_c" does not exist
insert into tb_c values (1,'fff',1,'2019-12-31',true,'fff',1.1);
insert into tb_c values (2,'ggg',2,'2020-01-01',false,'ggg',2.2);
insert into tb_c values (3,'hhh',3,'2020-02-01',true,'hhh',3.3);
insert into tb_c values (4,'iii',4,'2020-03-01',false,'iii',4.4);
insert into tb_c values (5,'jjj',5,'2020-04-01',true,'jjj',5.5);


SELECT c.relname AS partition_name
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
WHERE p.relname = 'tb_p'
ORDER BY c.relname;


-- 查看各分区中数据
select * from tb_p partition (tb_p_p1)order by c4;
select * from tb_p partition (sys_p1)order by c4;
select * from tb_p partition (sys_p2)order by c4;
select * from tb_p partition (sys_p3)order by c4;
select * from tb_p partition (sys_p4)order by c4;
select * from tb_c;

--ERROR: syntax error at or near "exchange"
alter table tb_p exchange partition (sys_p1) with table tb_c with validation verbose;

select * from tb_p partition (tb_p_p1)order by c4;
select * from tb_p partition (sys_p1)order by c4;
select * from tb_p partition (sys_p2)order by c4;
select * from tb_p partition (sys_p3)order by c4;
select * from tb_p partition (sys_p4)order by c4;

--ERROR: relation "tb_c" does not exist
select * from tb_c;

SELECT c.relname AS partition_name
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
WHERE p.relname = 'tb_p'
ORDER BY c.relname;


drop table if exists tb_p;
drop table if exists tb_c;
drop tablespace if exists tsp_1;
drop tablespace if exists tsp_2;