
-- @owner yuchen
-- @testpoint: 结合except排除列，搭配不支持关键字，合理报错

--step1: 建表; expect: 成功
drop table if exists t_select_into_0081_1;
create table t_select_into_0081_1 (id int,c_clob varchar(10));
drop table if exists t_select_into_0081_2;
create table t_select_into_0081_2 (id int,c_clob varchar(10));

--step2: 插入数据; expect: 成功
insert into t_select_into_0081_1 values(1,'a');
insert into t_select_into_0081_1 values(1,'b');
insert into t_select_into_0081_1 values(1,'c');
insert into t_select_into_0081_1 values(1,'d');
insert into t_select_into_0081_2 values(1,'a');
insert into t_select_into_0081_2 values(2,'f');
insert into t_select_into_0081_2 values(2,'g');
insert into t_select_into_0081_2 values(2,'h');

--step3: 查询数据并将结果插入到表; expect: 失败
select * into t_select_into_0081_3 from t_select_into_0081_1 for update except select * from t_select_into_0081_2;
select * into t_select_into_0081_4 from t_select_into_0081_1 for no key update except select * from t_select_into_0081_2;
select * into t_select_into_0081_5 from t_select_into_0081_1 for share except select * from t_select_into_0081_2;
select * into t_select_into_0081_6 from t_select_into_0081_1 for key share except select * from t_select_into_0081_2;

--step4: 清理环境; expect: 成功
drop table if exists t_select_into_0081_1;
drop table if exists t_select_into_0081_2;