
-- @owner yuchen
-- @testpoint: where子句使用条件过滤结果

--step1: 建表; expect: 成功
drop table if exists t_select_into_0059_1;
create table t_select_into_0059_1(id int,c_text text);

--step2: 插入数据; expect: 成功
insert into t_select_into_0059_1 values(1,'a');
insert into t_select_into_0059_1 values(2,'b');
insert into t_select_into_0059_1 values(3,'c');
insert into t_select_into_0059_1 values(4,'d');

--step3: 查询数据并将结果插入到表; expect: 成功
select * into t_select_into_0059_2 from t_select_into_0059_1 where id > 2;
select * into t_select_into_0059_3 from t_select_into_0059_1 where id < 3;
select * into t_select_into_0059_4 from t_select_into_0059_1 where id = 3;

--step4: 查询新建表; expect: 成功
select * from t_select_into_0059_2;
select * from t_select_into_0059_3;
select * from t_select_into_0059_4;

--step5: 清理环境; expect: 成功
drop table if exists t_select_into_0059_1;
drop table if exists t_select_into_0059_2;
drop table if exists t_select_into_0059_3;
drop table if exists t_select_into_0059_4;