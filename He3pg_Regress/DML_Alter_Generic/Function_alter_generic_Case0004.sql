-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 创建聚合函数，成功
CREATE AGGREGATE alt_agg1 (
  sfunc1 = int4pl, basetype = int4, stype1 = int4, initcond = 0
);
CREATE AGGREGATE alt_agg2 (
  sfunc1 = int4mi, basetype = int4, stype1 = int4, initcond = 0
);