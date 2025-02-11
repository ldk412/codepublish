-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 43：Data-modifying statements in WITH - DELETE ... RETURNING（预期成功）

-- Data-modifying statements in WITH - DELETE ... RETURNING，预期成功
WITH t AS (
    DELETE FROM y
    WHERE a <= 10
    RETURNING *
)
SELECT * FROM t;