-- @testpoint: Regress, Function, Aggregates
-- @owner: zhangwenlin
-- 创建临时表 bool_test，成功
DROP TABLE IF EXISTS bool_test;
CREATE TEMPORARY TABLE bool_test(
  b1 BOOL,
  b2 BOOL,
  b3 BOOL,
  b4 BOOL);