
-- @testpoint: 指定视图名查询数据
-- @owner: yuchen

--step1: 建表; expect: 成功
drop table if exists t_select_into_0039_1;
create table t_select_into_0039_1(id int,c_text text);

--step2: 插入数据; expect: 成功
insert into t_select_into_0039_1 values(1,'abcd');
insert into t_select_into_0039_1 values(2,'abcde');
insert into t_select_into_0039_1 values(3,'abcdefg');
insert into t_select_into_0039_1 values(4,'sdfgfhjj');

--step3: 创建视图; expect: 成功
create view v_select_into_0039_1 as select * from t_select_into_0039_1;

--step4: 查询视图并将结果插入表; expect: 成功
select * into t_select_into_0039_2 from v_select_into_0039_1;

--step5: 查询插入的表; expect: 成功
select * from t_select_into_0039_2;

--step6: 清理环境; expect: 成功
drop view if exists v_select_into_0039_1;
drop table if exists t_select_into_0039_1;
drop table if exists t_select_into_0039_2;
