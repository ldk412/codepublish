
-- @testpoint: group by分组结合having条件筛选结果
-- @owner: yuchen

--test1: group by分组结合having条件筛选结果
--step1: 建表; expect: 成功
drop table if exists t_select_into_0019_1;
create table t_select_into_0019_1(id int,c_text text,num int);

--step2: 插入数据; expect: 成功
insert into t_select_into_0019_1 values(1,'a',5);
insert into t_select_into_0019_1 values(1,'a',5);
insert into t_select_into_0019_1 values(2,'a',6);
insert into t_select_into_0019_1 values(2,'a',6);
insert into t_select_into_0019_1 values(3,'b',7);
insert into t_select_into_0019_1 values(3,'b',7);
insert into t_select_into_0019_1 values(4,'b',8);
insert into t_select_into_0019_1 values(4,'b',8);

--step3: 查询表数据并将结果插入到表; expect: 成功
select count(*),id into t_select_into_0019_2 from t_select_into_0019_1 group by id having id > 1;

--step4: 查询插入的表; expect: 成功
select * from t_select_into_0019_2;

--step5: 清理环境; expect: 成功
drop table if exists t_select_into_0019_1;
drop table if exists t_select_into_0019_2;
