-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 12：Test behavior with an unknown-type literal in the WITH（预期失败，不支持）

-- Test behavior with an unknown-type literal in the WITH，预期失败，不支持
WITH q AS (SELECT 'foo' AS x)
SELECT x, x IS OF (text) AS is_text FROM q;