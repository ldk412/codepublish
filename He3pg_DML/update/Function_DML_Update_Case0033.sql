
-- @testpoint: update order by使用时，无论是否使用limit，排序都可生效

--step1:建表并插入数据;expect:成功
drop table if exists t_update_0033_01;
create table t_update_0033_01(a int primary key,b int);
insert into t_update_0033_01 values(1,1);
insert into t_update_0033_01 values(2,2);
insert into t_update_0033_01 values(3,3);
insert into t_update_0033_01 values(4,4);

--step2:update order by结合使用;expect:成功
update t_update_0033_01 set a = a+1 order by a desc;
select * from t_update_0033_01;

--step3:建表并插入数据;expect:成功
drop table if exists t_update_0033_02;
create table t_update_0033_02(a int primary key,b int);
insert into t_update_0033_02 values(1,1);
insert into t_update_0033_02 values(2,2);
insert into t_update_0033_02 values(3,3);
insert into t_update_0033_02 values(4,4);

--step4:update order by结合limit使用，对比和步骤3的查询结果;expect:update order by使用时，是否使用limit，排序都可生效
update t_update_0033_02 set a = a+1 order by a desc limit 10;
select * from t_update_0033_02;

--step5:清理环境;expect:成功
drop table if exists t_update_0033_01;
drop table if exists t_update_0033_02;
