-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 12：Test behavior with an unknown-type literal in the WITH（预期成功）

-- Test behavior with an unknown-type literal in the WITH，预期成功
WITH q AS (SELECT 'foo' AS x)
SELECT x, x IS OF (text) AS is_text FROM q;