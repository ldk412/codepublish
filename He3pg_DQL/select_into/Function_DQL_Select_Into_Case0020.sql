
-- @testpoint: 没有group by分组，having条件筛选结果，合理报错
-- @owner: yuchen

--test1: 没有group by分组，having条件筛选结果，合理报错
--step1: 建表; expect: 成功
drop table if exists t_select_into_0020_1;
create table t_select_into_0020_1(id int,c_text text,num int);

--step2: 插入数据; expect: 成功
insert into t_select_into_0020_1 values(1,'a',5);
insert into t_select_into_0020_1 values(1,'a',5);
insert into t_select_into_0020_1 values(2,'a',6);
insert into t_select_into_0020_1 values(2,'a',6);
insert into t_select_into_0020_1 values(3,'b',7);
insert into t_select_into_0020_1 values(3,'b',7);
insert into t_select_into_0020_1 values(4,'b',8);
insert into t_select_into_0020_1 values(4,'b',8);

--step3: 查询表数据并将结果插入到表; expect: 失败
select id into t_select_into_0020_2 from t_select_into_0020_1 having id > 1;

--step4: 清理环境; expect: 成功
drop table if exists t_select_into_0020_1;
