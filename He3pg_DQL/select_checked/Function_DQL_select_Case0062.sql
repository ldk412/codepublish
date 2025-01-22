-- @owner: @li-xin12345
-- @date: 2023/1/29
-- @testpoint: max_parallel_workers_per_gather=max_parallel_workers_per_gather=4时，执行full join查询皆能成功

-- step1:建表并插入数据;expect:成功
drop table if exists t_select_0070;
create table t_select_0070(c1 int,c2 varchar(20),c3 varchar(20),c4 int);
insert into t_select_0070 values(1,'li','adjani',100);
insert into t_select_0070 values(2,'li','adjani',2000);
insert into t_select_0070 values(3,'li','adjani',5000);

-- step2:设置set max_parallel_workers_per_gather=1;expect:成功
set max_parallel_workers_per_gather=1;
show max_parallel_workers_per_gather;

-- step3:执行full join 查询;expect:成功
select * from t_select_0070 t1 full join t_select_0070 t2
on t1.c1 = t2.c4
order by 1,2,3,4;

-- step4:设置set query_dop=4;expect:成功
set max_parallel_workers_per_gather=4;

-- step5:执行full join 查询;expect:成功
select * from t_select_0070 t1 full join t_select_0070 t2
on t1.c1= t2.c4
order by 1,2,3,4;

-- step6:清理环境;expect:成功
drop table if exists t_select_0070;
set max_parallel_workers_per_gather=1;