
-- @owner yuchen
-- @testpoint: 结合window子句，窗口定义partition by和order by

--step1: 建表; expect: 成功
drop table if exists t_select_into_0067_1;
create table t_select_into_0067_1 (id int,c_clob varchar(10));

--step2: 插入数据; expect: 成功
insert into t_select_into_0067_1 values(1,'x');
insert into t_select_into_0067_1 values(1,'n');
insert into t_select_into_0067_1 values(2,'e');
insert into t_select_into_0067_1 values(2,'j');
insert into t_select_into_0067_1 values(3,'q');
insert into t_select_into_0067_1 values(3,'l');
insert into t_select_into_0067_1 values(4,'t');
insert into t_select_into_0067_1 values(4,'v');

--step3: 查询数据并将结果插入到表; expect: 成功
select *,first_value(c_clob) over w2 into t_select_into_0067_2 from t_select_into_0067_1 window w1 as (partition by id),w2 as (w1 order by c_clob);

--step4: 查询新建表; expect: 成功
select * from t_select_into_0067_2;

--step5: 清理环境; expect: 成功
drop table if exists t_select_into_0067_1;
drop table if exists t_select_into_0067_2;