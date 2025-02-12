-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 14：In a perfect world, this would work and resolve the literal as int ...（预期失败，不支持）

-- In a perfect world, this would work and resolve the literal as int ...，预期失败，不支持
WITH RECURSIVE t(n) AS (
    SELECT '7'
UNION ALL
    SELECT n+1 FROM t WHERE n < 10
)
SELECT n, n IS OF (int) AS is_int FROM t;
-- ERROR:  operator does not exist: text + integer