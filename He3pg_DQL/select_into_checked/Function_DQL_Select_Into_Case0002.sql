
-- @testpoint: select all，查询多个列，插入临时表，from表名 别名 多个列别名
-- @owner: yuchen

--test1: select all，查询多个列，插入临时表，from表名 别名 多个列别名
--step1: 建表; expect: 成功
drop table if exists t_select_into_0002_1;
create table t_select_into_0002_1(id int,c_text text);

--step2: 插入数据; expect: 成功
insert into t_select_into_0002_1 values(1,'abcd');
insert into t_select_into_0002_1 values(2,'abcde');
insert into t_select_into_0002_1 values(3,'abcdefg');
insert into t_select_into_0002_1 values(4,'sdfgfhjj');

--step3: 查询表数据并将结果插入到临时表; expect: 成功
select all t1.s1,t1.s2 into temp t_select_into_0002_2 from t_select_into_0002_1 t1(s1,s2);

--step4: 查询插入的临时表; expect: 成功
select * from t_select_into_0002_2;

--step5: 清理环境; expect: 成功
drop table if exists t_select_into_0002_1;
drop table if exists t_select_into_0002_2;
