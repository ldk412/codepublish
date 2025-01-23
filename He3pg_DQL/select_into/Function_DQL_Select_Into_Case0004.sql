
-- @testpoint: distinct on针对某一值去重查询表数据，多个列名起别名不省略as，插入数据到全局临时表
-- @owner: yuchen

--test1: distinct on针对某一字段去重查询表数据，多个列名起别名不省略as，插入数据到全局临时表
--step1: 建表; expect: 成功
drop table if exists t_select_into_0004_1;
create table t_select_into_0004_1(id int,c_text text);

--step2: 插入数据; expect: 成功
insert into t_select_into_0004_1 values(1,'abcd');
insert into t_select_into_0004_1 values(1,'abcd');
insert into t_select_into_0004_1 values(3,'abcdefg');
insert into t_select_into_0004_1 values(4,'sdfgfhjj');

--step3: 查询表数据并将结果插入到临时表; expect: 成功
select distinct id as t1,c_text as t2 into global temporary table t_select_into_0004_2 from t_select_into_0004_1;

--step4: 查询插入的临时表; expect: 成功
select * from t_select_into_0004_2;

--step5: 清理环境; expect: 成功
drop table if exists t_select_into_0004_1;
drop table if exists t_select_into_0004_2;
