-- @testpoint: 使用input_data_type为any格式上创建一个零参聚合函数,合理报错
-- @owner: fanfada

--step1:创建一个零参聚合函数 expect:合理报错
drop aggregate if exists a_aggregate_case0022(any) cascade;
create aggregate a_aggregate_case0022(any)
(
  sfunc = pg_column_size,
  stype =int,
  initcond= '0'
);
