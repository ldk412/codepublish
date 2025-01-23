
-- @testpoint: order by与distinct关键字一起使用，不查询order by的字段,合理报错
-- @owner: yuchen

--step1: 建表; expect: 成功
drop table if exists t_select_into_0027_1;
create table t_select_into_0027_1(id int,c_text text);

--step2: 插入数据; expect: 成功
insert into t_select_into_0027_1 values(1,'a');
insert into t_select_into_0027_1 values(2,'a');
insert into t_select_into_0027_1 values(3,'b');
insert into t_select_into_0027_1 values(4,'c');
insert into t_select_into_0027_1 values(5,'d');
insert into t_select_into_0027_1 values(6,'e');
insert into t_select_into_0027_1 values(7,'f');
insert into t_select_into_0027_1 values(8,'g');

--step3: 查询表数据并将结果插入到表; expect: 失败
select distinct c_text into t_select_into_0027_2 from t_select_into_0027_1 order by id;

--step4: 清理环境; expect: 成功
drop table if exists t_select_into_0027_1;
