
-- @owner yuchen
-- @testpoint: from子句中已经有指定表连接关系，再在where子句中使用"(+)",合理报错

--step1: 建表; expect: 成功
drop table if exists t_select_into_0061_1;
create table t_select_into_0061_1(id int,c_text text);
drop table if exists t_select_into_0061_2;
create table t_select_into_0061_2(id int,c_text1 text);

--step2: 插入数据; expect: 成功
insert into t_select_into_0061_1 values(1,'h');
insert into t_select_into_0061_1 values(2,'G');
insert into t_select_into_0061_1 values(3,'f');
insert into t_select_into_0061_1 values(4,'E');
insert into t_select_into_0061_2 values(1,'h');
insert into t_select_into_0061_2 values(2,'G');
insert into t_select_into_0061_2 values(7,'b');
insert into t_select_into_0061_2 values(8,'a');

--step3: 连接表查询数据并将结果插入到表; expect: 失败
select c_text,c_text1 into t_select_into_0061_3 from t_select_into_0061_1 natural inner join t_select_into_0061_2 where t_select_into_0061_1.id = t_select_into_0061_2.id(+);

--step4: 清理环境; expect: 成功
drop table if exists t_select_into_0061_1;
drop table if exists t_select_into_0061_2;