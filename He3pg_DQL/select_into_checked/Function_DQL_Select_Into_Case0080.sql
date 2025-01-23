
-- @owner yuchen
-- @testpoint: ustore表加锁

--step1: 建表; expect: 成功
drop table if exists t_select_into_0095_1;
create table t_select_into_0095_1 (id int,c_clob varchar(10));

--step2: 插入数据; expect: 成功
insert into t_select_into_0095_1 values(1,'a');
insert into t_select_into_0095_1 values(1,'b');
insert into t_select_into_0095_1 values(1,'c');
insert into t_select_into_0095_1 values(1,'d');

--step3: 查询表并将结果插入新表; expect: 成功
select * into t_select_into_0095_2 from t_select_into_0095_1 for no key update;
select * into t_select_into_0095_3 from t_select_into_0095_1 for key share;

--step4: 清理环境; expect: 成功
drop table if exists t_select_into_0095_1;
drop table if exists t_select_into_0095_2;
drop table if exists t_select_into_0095_3;