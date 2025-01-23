
-- @testpoint: group by按多个列分组
-- @owner: yuchen

--test1: group group by按多个列分组
--step1: 建表; expect: 成功
drop table if exists t_select_into_0014_1;
create table t_select_into_0014_1(id int,c_text text,num int);

--step2: 插入数据; expect: 成功
insert into t_select_into_0014_1 values(1,'a',5);
insert into t_select_into_0014_1 values(2,'a',5);
insert into t_select_into_0014_1 values(3,'a',6);
insert into t_select_into_0014_1 values(4,'a',6);
insert into t_select_into_0014_1 values(5,'b',7);
insert into t_select_into_0014_1 values(6,'b',7);
insert into t_select_into_0014_1 values(7,'b',8);
insert into t_select_into_0014_1 values(8,'b',8);

--step3: 查询表数据并将结果插入到表; expect: 成功
select sum(id),count(*),c_text into t_select_into_0014_2 from t_select_into_0014_1 group by (c_text,num);

--step4: 查询插入的表; expect: 成功
select * from t_select_into_0014_2;

--step5: 清理环境; expect: 成功
drop table if exists t_select_into_0014_1;
drop table if exists t_select_into_0014_2;
