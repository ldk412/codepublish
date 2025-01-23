
-- @owner yuchen
-- @testpoint: 结合union取并集

--step1: 建表; expect: 成功
drop table if exists t_select_into_0076_1;
create table t_select_into_0076_1 (id int,c_clob varchar(10));
drop table if exists t_select_into_0076_2;
create table t_select_into_0076_2 (id int,c_clob varchar(10));

--step2: 插入数据; expect: 成功
insert into t_select_into_0076_1 values(1,'a');
insert into t_select_into_0076_1 values(1,'b');
insert into t_select_into_0076_1 values(1,'c');
insert into t_select_into_0076_1 values(1,'d');
insert into t_select_into_0076_2 values(1,'a');
insert into t_select_into_0076_2 values(2,'f');
insert into t_select_into_0076_2 values(2,'g');
insert into t_select_into_0076_2 values(2,'h');

--step3: 查询数据并将结果插入到表; expect: 成功
select * into t_select_into_0076_3 from t_select_into_0076_1 union select * from t_select_into_0076_2;
select * into t_select_into_0076_4 from t_select_into_0076_1 union distinct select * from t_select_into_0076_2;
select * into t_select_into_0076_5 from t_select_into_0076_1 union all select * from t_select_into_0076_2;
(select * into t_select_into_0076_6 from t_select_into_0076_1 order by c_clob desc limit 2) union all select * from t_select_into_0076_2;

--step4: 查看新建表; expect: 成功
select * from t_select_into_0076_3;
select * from t_select_into_0076_4;
select * from t_select_into_0076_5;
select * from t_select_into_0076_6;

--step5: 清理环境; expect: 成功
drop table if exists t_select_into_0076_1;
drop table if exists t_select_into_0076_2;
drop table if exists t_select_into_0076_3;
drop table if exists t_select_into_0076_4;
drop table if exists t_select_into_0076_5;
drop table if exists t_select_into_0076_6;