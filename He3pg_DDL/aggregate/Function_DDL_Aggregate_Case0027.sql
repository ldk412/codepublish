-- @testpoint: 创建一个stype与状态函数数据类型不一致的聚合函数，合理报错
-- @owner: fanfada

--step1:创建一个stype与状态函数数据类型不一致的聚合函数 expect:合理报错
drop aggregate if exists a_aggregate_case0027(*) cascade;
create aggregate a_aggregate_case0027(anyarray)
(
  sfunc = array_union,
  stype = integer,
  initcond= '{}'
);

--step2:清理环境;expect:成功
drop aggregate if exists a_aggregate_case0027(*) cascade;
