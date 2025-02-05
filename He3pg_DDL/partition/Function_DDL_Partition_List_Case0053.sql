-- @owner: guochongtao
-- @testpoint: List分区表结合LIKE INCLUDING CONSTRAINTS参数，部分测试点合理报错

--step01:创建list分区表;expect:成功
drop table if exists t_partition_list_0053_01;
drop table if exists t_partition_list_0053_02;

create table t_partition_list_0053_01
(
    id      integer,
    p_age   integer check (p_age > 0),
    filename varchar(255),
    text    varchar(2000)
)
partition by list (id);

-- 创建分区
create table t_partition_list_0053_01_p1 partition of t_partition_list_0053_01 for values in (1);
create table t_partition_list_0053_01_p2 partition of t_partition_list_0053_01 for values in (2);
create table t_partition_list_0053_01_p3 partition of t_partition_list_0053_01 for values in (3);

-- step02: 插入数据; expect: 合理报错
insert into t_partition_list_0053_01 (id, p_age, text) values (1, 15, '老师');  -- 成功
insert into t_partition_list_0053_01 (id, p_age, text) values (2, 0, '老师');   -- 报错：违反约束 p_age > 0
insert into t_partition_list_0053_01 (id, p_age, text) values (2, -15, '老师'); -- 报错：违反约束 p_age > 0

-- step03: 查看数据; expect: 成功
select * from t_partition_list_0053_01 order by id asc;

-- step04: 使用like参数建表; expect: 成功
create table t_partition_list_0053_02 (like t_partition_list_0053_01 including constraints);

-- step05: 插入数据; expect: 合理报错
insert into t_partition_list_0053_02 (id, p_age, text) values (1, 15, '老师');  -- 成功
insert into t_partition_list_0053_02 (id, p_age, text) values (2, 0, '老师');   -- 报错：违反约束 p_age > 0
insert into t_partition_list_0053_02 (id, p_age, text) values (2, -15, '老师'); -- 报错：违反约束 p_age > 0

-- step06: 查看数据; expect: 成功
select * from t_partition_list_0053_02 order by id asc;

-- step07: 清理环境; expect: 成功
drop table if exists t_partition_list_0053_01;
drop table if exists t_partition_list_0053_02;