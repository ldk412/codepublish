
-- @testpoint: 嵌套系统函数使用

--step1:创建嵌套系统函数的聚合函数 expect:成功
drop aggregate if exists a_aggregate_case0028(anyarray) cascade;
create aggregate a_aggregate_case0028(anyarray)
(
  sfunc = array_union,
  stype = anyarray,
  initcond= '{}'
);

--step2:创建表并插入数据 expect:成功
drop table if exists t_aggregate_case0028;
create table t_aggregate_case0028(id int);
insert into t_aggregate_case0028 values (1),(2),(3);

--step3:调用函数 expect:成功
select a_aggregate_case0028(array[id]) from t_aggregate_case0028;

--step4:清理环境 expect:成功
drop table if exists t_aggregate_case0028;
drop aggregate if exists a_aggregate_case0028(anyarray) cascade;
