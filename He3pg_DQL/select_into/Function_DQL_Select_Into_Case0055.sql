
-- @owner yuchen
-- @testpoint: (+)作用的表，不在当前查询的from子句中，合理报错

--step1: 建表; expect: 成功
drop table if exists t_select_into_0062_1;
create table t_select_into_0062_1(id int,c_text text);
drop table if exists t_select_into_0062_2;
create table t_select_into_0062_2(id int,c_text1 text);
drop table if exists t_select_into_0062_3;
create table t_select_into_0062_3(id int,c_text2 text);

--step2: 插入数据; expect: 成功
insert into t_select_into_0062_1 values(1,'h');
insert into t_select_into_0062_1 values(2,'G');
insert into t_select_into_0062_1 values(3,'f');
insert into t_select_into_0062_1 values(4,'E');
insert into t_select_into_0062_2 values(1,'h');
insert into t_select_into_0062_2 values(2,'G');
insert into t_select_into_0062_2 values(7,'b');
insert into t_select_into_0062_2 values(8,'a');
insert into t_select_into_0062_3 values(1,'h');
insert into t_select_into_0062_3 values(2,'G');
insert into t_select_into_0062_3 values(0,'c');
insert into t_select_into_0062_3 values(9,'d');

--step3: 连接表查询数据并将结果插入到表; expect: 失败
select c_text,c_text1 into t_select_into_0062_4 from t_select_into_0062_1,t_select_into_0062_2 where t_select_into_0062_1.id = t_select_into_0062_3.id;

--step4: 清理环境; expect: 成功
drop table if exists t_select_into_0062_1;
drop table if exists t_select_into_0062_2;
drop table if exists t_select_into_0062_3;