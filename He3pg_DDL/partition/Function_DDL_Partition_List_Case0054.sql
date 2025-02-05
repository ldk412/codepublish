-- @owner: guochongtao
-- @testpoint: List分区表以隔离级别为READ COMMITTED，访问模式为READ ONLY启动事务,部分测试点合理报错

--step01:创建list分区表;expect:成功
drop table if exists t_partition_list_0054;

create table t_partition_list_0054
(
    id          integer,
    use_filename varchar(20),
    filename    varchar(255),
    text        varchar(2000)
)
partition by list (id);

-- 创建分区
create table t_partition_list_0054_p1 partition of t_partition_list_0054 for values in (1);
create table t_partition_list_0054_p2 partition of t_partition_list_0054 for values in (2);
create table t_partition_list_0054_p3 partition of t_partition_list_0054 for values in (3);
create table t_partition_list_0054_p4 partition of t_partition_list_0054 for values in (4);

-- step02: 以隔离级别为READ COMMITTED，访问模式为READ ONLY启动事务插入数据; expect: 合理报错
begin;
set transaction isolation level read committed;
set transaction read only;

insert into t_partition_list_0054 (id, use_filename, filename, text) values (1, 'file1', 'path1', 'text1');  -- 报错：只读事务不能插入数据
commit;
/

-- step03: 查看数据; expect: 成功
select * from t_partition_list_0054 order by id asc;

-- step04: 清理数据; expect: 成功
drop table if exists t_partition_list_0054;

