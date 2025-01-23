
-- @testpoint: 查询普通表数据,并将查询结果插入新表
-- @owner: yuchen

--test1: 查询普通表数据,并将查询结果插入新表
--step1: 建表; expect: 成功
drop table if exists t_select_into_0001_1;
create table t_select_into_0001_1(id int,c_text text);

--step2: 插入数据; expect: 成功
insert into t_select_into_0001_1 values(1,'abcd');
insert into t_select_into_0001_1 values(2,'abcde');
insert into t_select_into_0001_1 values(3,'abcdefg');
insert into t_select_into_0001_1 values(4,'sdfgfhjj');

--step3: 查询表数据并将结果插入到表; expect: 成功
select * into t_select_into_0001_2 from t_select_into_0001_1;

--step4: 查询插入的表; expect: 成功
select * from t_select_into_0001_2;

--step5:清理环境;expect:成功
drop table if exists t_select_into_0001_1;
drop table if exists t_select_into_0001_2;
