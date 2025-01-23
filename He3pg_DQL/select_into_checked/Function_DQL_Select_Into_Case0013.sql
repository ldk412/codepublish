
-- @testpoint: group by按单个列分组
-- @owner: yuchen

--test1: group by按单个列分组
--step1: 建表; expect: 成功
drop table if exists t_select_into_0013_1;
create table t_select_into_0013_1(id int,c_text text);

--step2: 插入数据; expect: 成功
insert into t_select_into_0013_1 values(1,'a');
insert into t_select_into_0013_1 values(2,'a');
insert into t_select_into_0013_1 values(3,'b');
insert into t_select_into_0013_1 values(4,'b');

--step3: 查询表数据并将结果插入到表; expect: 成功
select sum(id),c_text into t_select_into_0013_2 from t_select_into_0013_1 group by c_text;

--step4: 查询插入的表; expect: 成功
select * from t_select_into_0013_2;

--step5: 清理环境; expect: 成功
drop table if exists t_select_into_0013_1;
drop table if exists t_select_into_0013_2;
