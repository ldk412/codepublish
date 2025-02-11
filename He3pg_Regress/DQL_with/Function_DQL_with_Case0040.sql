-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 42：Data-modifying statements in WITH - UPDATE ... RETURNING（预期成功）

-- Data-modifying statements in WITH - UPDATE ... RETURNING，预期成功
WITH t AS (
    SELECT a FROM y
)
UPDATE y SET a = y.a-10 FROM t WHERE y.a > 20 AND t.a = y.a RETURNING y.a;