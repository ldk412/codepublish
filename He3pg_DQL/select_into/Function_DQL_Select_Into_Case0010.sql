
-- @testpoint: 查询普通表数据并添加分区名,插入到新表
-- @owner: yuchen

--test1: 查询普通表数据并添加分区名,插入到新表
--step1: 建表; expect: 成功
drop table if exists t_select_into_0010_1;
create table t_select_into_0010_1(id int,num int);

--step2: 插入数据; expect: 成功
insert into t_select_into_0010_1 values(1,5);
insert into t_select_into_0010_1 values(2,6);
insert into t_select_into_0010_1 values(3,7);
insert into t_select_into_0010_1 values(4,8);

--step3: 查询表数据并将结果插入到表; expect: 成功
select * into t_select_into_0010_2 from t_select_into_0010_1 partition (p1);

--step4: 清理环境; expect: 成功
drop table if exists t_select_into_0010_1;
drop table if exists t_select_into_0010_2;
