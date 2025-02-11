-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 13：WITH RECURSIVE - SELECT 'foo'（预期成功）

-- WITH RECURSIVE - SELECT 'foo'，预期成功
WITH RECURSIVE t(n) AS (
    SELECT 'foo'
UNION ALL
    SELECT n || ' bar' FROM t WHERE length(n) < 20
)
SELECT n, n IS OF (text) AS is_text FROM t;