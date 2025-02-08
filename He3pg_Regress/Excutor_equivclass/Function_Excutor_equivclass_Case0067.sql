-- @testpoint: Regress, Function, Excutor_equivclass
-- @owner: jikang 
-- 预期结果：执行成功，返回查询计划
EXPLAIN (COSTS OFF)
  SELECT * FROM tenk1 WHERE unique1 = unique1 AND unique2 = unique2;