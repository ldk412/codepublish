-- @testpoint: Regress, Function, Excutor_equivclass
-- @owner: jikang 
-- 预期结果：执行成功，返回查询计划
drop table if exists tenk1;
create table tenk1 (unique1 int8 primary key, unique2 int8);

EXPLAIN (COSTS OFF)
  SELECT * FROM tenk1 WHERE unique1 = unique1 AND unique2 = unique2;