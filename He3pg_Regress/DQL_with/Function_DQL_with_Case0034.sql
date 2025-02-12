-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 36：test WITH attached to intermediate-level set operation - RECURSIVE（预期成功）

-- test WITH attached to intermediate-level set operation - RECURSIVE，预期成功
WITH RECURSIVE outermost(x) AS (
  SELECT 1
  UNION (WITH innermost as (SELECT 2)
         SELECT * FROM outermost
         UNION SELECT * FROM innermost)
)
SELECT * FROM outermost ORDER BY 1;