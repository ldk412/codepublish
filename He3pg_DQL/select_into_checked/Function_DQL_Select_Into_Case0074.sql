
-- @owner yuchen
-- @testpoint: 结合minus排除列

--step1: 建表; expect: 成功
drop table if exists t_select_into_0082_1;
create table t_select_into_0082_1 (id int,c_clob varchar(10));
drop table if exists t_select_into_0082_2;
create table t_select_into_0082_2 (id int,c_clob varchar(10));

--step2: 插入数据; expect: 成功
insert into t_select_into_0082_1 values(1,'a');
insert into t_select_into_0082_1 values(1,'b');
insert into t_select_into_0082_1 values(1,'b');
insert into t_select_into_0082_1 values(1,'c');
insert into t_select_into_0082_1 values(1,'d');
insert into t_select_into_0082_1 values(1,'d');
insert into t_select_into_0082_2 values(1,'a');
insert into t_select_into_0082_2 values(1,'b');
insert into t_select_into_0082_2 values(1,'c');
insert into t_select_into_0082_2 values(1,'c');
insert into t_select_into_0082_2 values(2,'f');
insert into t_select_into_0082_2 values(2,'g');

--step3: 查询数据并将结果插入到表; expect: 成功
select * into t_select_into_0082_3 from t_select_into_0082_1 minus select * from t_select_into_0082_2;
select * into t_select_into_0082_4 from t_select_into_0082_1 minus all select * from t_select_into_0082_2;

--step4: 查看新建表; expect: 成功
select * from t_select_into_0082_3;
select * from t_select_into_0082_4;

--step5: 清理环境; expect: 成功
drop table if exists t_select_into_0082_1;
drop table if exists t_select_into_0082_2;
drop table if exists t_select_into_0082_3;
drop table if exists t_select_into_0082_4;