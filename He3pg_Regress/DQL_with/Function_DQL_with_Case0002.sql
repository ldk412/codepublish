-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 4：Basic WITH（预期成功）

-- Basic WITH，预期成功
WITH q1(x,y) AS (SELECT 1,2)
SELECT * FROM q1, q1 AS q2;