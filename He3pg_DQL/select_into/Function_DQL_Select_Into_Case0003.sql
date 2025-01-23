
-- @testpoint: select distinct，查询单个列，插入本地临时表，from表名 别名
-- @owner: yuchen

--test1: select distinct，查询单个列，插入本地临时表，from表名 别名
--step1: 建表; expect: 成功
drop table if exists t_select_into_0003_1;
create table t_select_into_0003_1(id int,c_text text);

--step2: 插入数据; expect: 成功
insert into t_select_into_0003_1 values(1,'abcd');
insert into t_select_into_0003_1 values(2,'abcd');
insert into t_select_into_0003_1 values(3,'abcdefg');
insert into t_select_into_0003_1 values(4,'sdfgfhjj');

--step3: 查询表数据并将结果插入到临时表; expect: 成功
select distinct tc.c_text into local temp t_select_into_0003_2 from t_select_into_0003_1 tc;

--step4: 查询插入的临时表; expect: 成功
select * from t_select_into_0003_2;

--step5: 清理环境; expect: 成功
drop table if exists t_select_into_0003_1;
drop table if exists t_select_into_0003_2;
