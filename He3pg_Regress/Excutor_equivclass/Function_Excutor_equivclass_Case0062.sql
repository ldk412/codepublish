-- @testpoint: Regress, Function, Excutor_equivclass
-- @owner: jikang 
-- 预期结果：执行成功，返回查询计划
EXPLAIN (COSTS OFF)
  SELECT * FROM ec0 a, ec1 b
  WHERE a.ff = b.ff AND a.ff = 43::bigint::int8alias1;