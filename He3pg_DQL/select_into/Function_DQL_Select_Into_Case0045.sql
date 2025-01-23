
-- @testpoint: from子句使用表连接
-- @owner yuchen

--step1: 建表; expect: 成功
drop table if exists t_select_into_0052_1;
create table t_select_into_0052_1(id int,c_text text);
drop table if exists t_select_into_0052_2;
create table t_select_into_0052_2(id int,c_text1 text);

--step2: 插入数据; expect: 成功
insert into t_select_into_0052_1 values(1,'h');
insert into t_select_into_0052_1 values(2,'G');
insert into t_select_into_0052_1 values(3,'f');
insert into t_select_into_0052_1 values(4,'E');
insert into t_select_into_0052_2 values(1,'h');
insert into t_select_into_0052_2 values(2,'G');
insert into t_select_into_0052_2 values(7,'b');
insert into t_select_into_0052_2 values(8,'a');

--step3: 连接表查询数据并将结果插入到表; expect: 成功
select * into t_select_into_0052_3 from t_select_into_0052_1 natural inner join t_select_into_0052_2;
select t_select_into_0052_1.id c1,t_select_into_0052_2.id c2 into t_select_into_0052_4 from t_select_into_0052_1 left outer join t_select_into_0052_2 on t_select_into_0052_1.c_text= t_select_into_0052_2.c_text1;
select * into t_select_into_0052_5 from t_select_into_0052_1 right outer join t_select_into_0052_2 using(id);
select t_select_into_0052_1.id c1,t_select_into_0052_2.id c2 into t_select_into_0052_6 from t_select_into_0052_1 full outer join t_select_into_0052_2 on t_select_into_0052_1.c_text= t_select_into_0052_2.c_text1;
select t_select_into_0052_1.id c1,t_select_into_0052_2.id c2 into t_select_into_0052_7 from t_select_into_0052_1 cross join t_select_into_0052_2;

--step4: 查询插入的表; expect: 成功
select * from t_select_into_0052_3;
select * from t_select_into_0052_4;
select * from t_select_into_0052_5;
select * from t_select_into_0052_6;
select * from t_select_into_0052_7;

--step5: 清理环境; expect: 成功
drop table if exists t_select_into_0052_1;
drop table if exists t_select_into_0052_2;
drop table if exists t_select_into_0052_3;
drop table if exists t_select_into_0052_4;
drop table if exists t_select_into_0052_5;
drop table if exists t_select_into_0052_6;
drop table if exists t_select_into_0052_7;