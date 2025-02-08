-- @testpoint: Regress, Function, Excutor_equivclass
-- @owner: jikang 
-- 预期结果：执行成功，返回查询计划
EXPLAIN (COSTS OFF)
  SELECT * FROM ec1 WHERE ff = f1 AND f1 = '42'::int8alias2;