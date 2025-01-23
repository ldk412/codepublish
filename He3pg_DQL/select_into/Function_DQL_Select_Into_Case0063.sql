
-- @owner yuchen
-- @testpoint: 结合window子句，窗口定义窗口框架rows following，合理报错

--step1: 建表; expect: 成功
drop table if exists t_select_into_0071_1;
create table t_select_into_0071_1 (id int,c_clob varchar(10));

--step2: 插入数据; expect: 成功
insert into t_select_into_0071_1 values(1,'x');
insert into t_select_into_0071_1 values(1,'n');
insert into t_select_into_0071_1 values(1,'e');
insert into t_select_into_0071_1 values(1,'j');
insert into t_select_into_0071_1 values(2,'q');
insert into t_select_into_0071_1 values(2,'l');
insert into t_select_into_0071_1 values(2,'t');
insert into t_select_into_0071_1 values(2,'v');

--step3: 查询数据并将结果插入到表; expect: 失败
select *,first_value(c_clob) over w into t_select_into_0071_2 from t_select_into_0071_1 window w as (partition by id rows unbounded following);
select *,first_value(c_clob) over w into t_select_into_0071_3 from t_select_into_0071_1 window w as (partition by id rows 1 following);

--step4: 清理环境; expect: 成功
drop table if exists t_select_into_0071_1;