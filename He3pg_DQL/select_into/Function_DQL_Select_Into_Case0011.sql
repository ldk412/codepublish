
-- @testpoint: 指定system方法和种子值采样查询数据
-- @owner: yuchen

--test1: 指定system方法和种子值采样查询数据
--step1: 建表; expect: 成功
drop table if exists t_select_into_0011_1;
create table t_select_into_0011_1(id int,num int);

--step2: 插入数据; expect: 成功
insert into t_select_into_0011_1 values(1,5);
insert into t_select_into_0011_1 values(2,6);
insert into t_select_into_0011_1 values(3,7);
insert into t_select_into_0011_1 values(4,8);

--step3: 查询表数据并将结果插入到表; expect: 成功
select * into t_select_into_0011_2 from t_select_into_0011_1 tablesample system (75) repeatable (3.141592654);

--step4: 查询插入的表; expect: 成功
select * from t_select_into_0011_2;

--step5: 清理环境; expect: 成功
drop table if exists t_select_into_0011_1;
drop table if exists t_select_into_0011_2;
