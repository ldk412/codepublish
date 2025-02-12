-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 32：test multiple WITH queries（预期成功）

-- test multiple WITH queries，预期成功
WITH RECURSIVE
  y (id) AS (VALUES (1)),
  x (id) AS (SELECT * FROM y UNION ALL SELECT id+1 FROM x WHERE id < 5)
SELECT * FROM x;