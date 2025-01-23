
-- @testpoint: from子句为select语句
-- @owner yuchen

--step1: 建表; expect: 成功
drop table if exists t_select_into_0049_1;
create table t_select_into_0049_1(id int,c_text text,num int);

--step2: 插入数据; expect: 成功
insert into t_select_into_0049_1 values(1,'a',5);
insert into t_select_into_0049_1 values(1,'a',5);
insert into t_select_into_0049_1 values(2,'a',6);
insert into t_select_into_0049_1 values(2,'a',6);
insert into t_select_into_0049_1 values(3,'b',7);
insert into t_select_into_0049_1 values(3,'b',7);
insert into t_select_into_0049_1 values(4,'b',8);
insert into t_select_into_0049_1 values(4,'b',8);

--step3: 查询表数据并将结果插入到表; expect: 成功
select * into t_select_into_0049_2 from (select * from t_select_into_0049_1) as s1;
select * into t_select_into_0049_3 from (select * from t_select_into_0049_1) as s1(c1);
select * into t_select_into_0049_4 from (select * from t_select_into_0049_1) s1(c1,c2);

--step4: 查询插入的表; expect: 成功
select * from t_select_into_0049_2;
select * from t_select_into_0049_3;
select * from t_select_into_0049_4;

--step5: 清理环境; expect: 成功
drop table if exists t_select_into_0049_1;
drop table if exists t_select_into_0049_2;
drop table if exists t_select_into_0049_3;
drop table if exists t_select_into_0049_4;