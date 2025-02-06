--@owner:huangwei
-- @testpoint: 分区,ALTER TABLE修改表分区名称，新分区名不符合标识符规范或已存在时合理报错

drop table if exists table8;

create table table8(
col_1 smallint,
col_2 char(30),
col_3 int,
col_4 date not null,
col_5 boolean,
col_6 nchar(30),
col_7 float
)
partition by range (col_4);

CREATE TABLE table8_p1 PARTITION OF table8
    FOR VALUES FROM (MINVALUE) TO ('2020-05-01');


-- 插入数据
insert into table8 values (1,'aaa',1,'2019-02-28',true,'aaa',1.1);
insert into table8 values (2,'bbb',2,'2020-02-28',false,'bbb',2.2);  --table8_p1
insert into table8 values (3,'ccc',3,'2020-02-29',true,'ccc',3.3);   --sys_p1

--ERROR: no partition of relation "table8" found for row
insert into table8 values (4,'ddd',4,'2021-02-28',false,'ddd',4.4);  --sys_p2

-- 查看分区表信息
SELECT c.relname AS partition_name
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
WHERE p.relname = 'test1'
ORDER BY c.relname;

-- 重命名时新分区名不符合标识符规范
alter table table8 rename partition table8_p1 to 9&;
alter table table8 rename partition table8_p1 to _-name1;
alter table table8 rename partition table8_p1 to @#$;
-- 重命名时新分区名已存在
alter table table8 rename partition sys_p1 to table8_p1;

-- 查看分区表信息
SELECT c.relname AS partition_name
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
WHERE p.relname = 'test1'
ORDER BY c.relname;

drop table if exists table8;