-- @testpoint: Regress, Function, Procedure_Fast_Default
-- @owner: huangwei
-- DELETE 语句测试，预期成功
DELETE FROM T WHERE pk BETWEEN 10 AND 20 RETURNING *;
EXPLAIN (VERBOSE TRUE, COSTS FALSE)
DELETE FROM T WHERE pk BETWEEN 10 AND 20 RETURNING *;