
-- @owner yuchen
-- @testpoint: 结合minus排除列，搭配不支持关键字，合理报错

--step1: 建表; expect: 成功
drop table if exists t_select_into_0083_1;
create table t_select_into_0083_1 (id int,c_clob varchar(10));
drop table if exists t_select_into_0083_2;
create table t_select_into_0083_2 (id int,c_clob varchar(10));

--step2: 插入数据; expect: 成功
insert into t_select_into_0083_1 values(1,'a');
insert into t_select_into_0083_1 values(1,'b');
insert into t_select_into_0083_1 values(1,'c');
insert into t_select_into_0083_1 values(1,'d');
insert into t_select_into_0083_2 values(1,'a');
insert into t_select_into_0083_2 values(2,'f');
insert into t_select_into_0083_2 values(2,'g');
insert into t_select_into_0083_2 values(2,'h');

--step3: 查询数据并将结果插入到表; expect: 失败
select * into t_select_into_0083_3 from t_select_into_0083_1 for update minus select * from t_select_into_0083_2;
select * into t_select_into_0083_4 from t_select_into_0083_1 for no key update minus select * from t_select_into_0083_2;
select * into t_select_into_0083_5 from t_select_into_0083_1 for share minus select * from t_select_into_0083_2;
select * into t_select_into_0083_6 from t_select_into_0083_1 for key share minus select * from t_select_into_0083_2;

--step4: 清理环境; expect: 成功
drop table if exists t_select_into_0083_1;
drop table if exists t_select_into_0083_2;