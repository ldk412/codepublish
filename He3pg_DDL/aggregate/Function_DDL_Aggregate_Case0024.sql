-- @testpoint: 使用basetype=''格式创建一个零参聚合函数,合理报错
-- @owner: fanfada

--step1:创建一个零参聚合函数 expect:合理报错
create aggregate a_aggregate_case0024
(
  basetype = '',
  sfunc = pg_column_size,
  stype =int,
  initcond= '0'
);
