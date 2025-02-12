-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 7：WITH RECURSIVE - SELECT (VALUES(1))（预期成功）

-- WITH RECURSIVE - SELECT (VALUES(1))，预期成功
WITH RECURSIVE t(n) AS (
    SELECT (VALUES(1))
UNION ALL
    SELECT n+1 FROM t WHERE n < 5
)
SELECT * FROM t;