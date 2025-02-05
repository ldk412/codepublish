-- @owner: guochongtao
-- @testpoint: List分区表以隔离级别为READ COMMITTED，访问模式为READ WRITE启动事务

--step01:创建list分区表;expect:成功
drop table if exists t_partition_list_0051;
create table t_partition_list_0051
(
    id          integer,
    use_filename varchar(20),
    filename    varchar(255),
    text        varchar(2000)
)
partition by list (id);

-- 创建分区
create table t_partition_list_0051_p1 partition of t_partition_list_0051 for values in (1);
create table t_partition_list_0051_p2 partition of t_partition_list_0051 for values in (2);
create table t_partition_list_0051_p3 partition of t_partition_list_0051 for values in (3);
create table t_partition_list_0051_p4 partition of t_partition_list_0051 for values in (4);

-- step02: 以隔离级别为READ COMMITTED，访问模式为READ WRITE启动事务插入数据;
begin;
set transaction isolation level read committed;
set transaction read write;

insert into t_partition_list_0051 values (1, 'file1', 'path1', 'text1');
insert into t_partition_list_0051 values (2, 'file2', 'path2', 'text2');
insert into t_partition_list_0051 values (3, 'file3', 'path3', 'text3');
insert into t_partition_list_0051 values (4, 'file4', 'path4', 'text4');

commit;
/

-- step03: 查看数据; expect: 成功
select * from t_partition_list_0051 order by id asc;

-- step04: 清理数据; expect: 成功
drop table if exists t_partition_list_0051;
