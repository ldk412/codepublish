--@owner:huangwei
-- @testpoint: 分区,MERGE PARTITIONS语法校验，分区数小于2或者合并后分区个数大于1合理报错
drop table if exists pttb;

create table pttb(
col_1 smallint,
col_2 char(30),
col_3 int,
col_4 date,
col_5 boolean,
col_6 nchar(30),
col_7 float
)
partition by range (col_4);
CREATE TABLE pttb_p1 PARTITION OF pttb
    FOR VALUES FROM (MINVALUE) TO ('2020-03-01');
CREATE TABLE pttb_p2 PARTITION OF pttb
    FOR VALUES FROM ('2020-03-01') TO ('2020-04-01');
CREATE TABLE pttb_p3 PARTITION OF pttb
    FOR VALUES FROM ('2020-04-01') TO ('2020-05-01');

-- 查看分区信息
SELECT c.relname AS partition_name
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
WHERE p.relname = 'pt5'
ORDER BY c.relname;


-- 插入数据
insert into pttb values (1,'aaa',1,'2020-02-23',true,'aaa',1.1);  --pttb_p1
insert into pttb values (2,'bbb',2,'2020-03-23',false,'bbb',2.2); --pttb_p2
insert into pttb values (3,'ccc',3,'2020-04-23',true,'ccc',3.3);  --pttb_p3

-- 查看分区信息
SELECT c.relname AS partition_name
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
WHERE p.relname = 'pt5'
ORDER BY c.relname;


-- merge partitions
-- expect: alter table merge 不支持
alter table pttb merge partitions pttb_p1 into partition pttb_p4;
alter table pttb merge partitions sys_p1, sys_p2 into partition sys_p4,sys_p5;

-- 查看分区信息
SELECT c.relname AS partition_name
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
WHERE p.relname = 'pt5'
ORDER BY c.relname;


drop table if exists pttb;