-- @testpoint: 使用basetype格式创建一个零参聚合函数
-- @owner: fanfada

--step1:创建一个零参聚合函数 expect:成功
drop aggregate if exists a_aggregate_case0021(*) cascade;
create aggregate a_aggregate_case0021
(
  basetype = any,
  sfunc = pg_column_size,
  stype =int,
  initcond= '0'
);

--step2:调用函数 expect:成功
select a_aggregate_case0021(*);

--step3:清理环境 expect:成功
drop aggregate if exists a_aggregate_case0021(*) cascade;
