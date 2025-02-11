-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 34：test WITH attached to intermediate-level set operation（预期成功）

-- test WITH attached to intermediate-level set operation，预期成功
WITH outermost(x) AS (
  SELECT 1
  UNION (WITH innermost as (SELECT 2)
         SELECT * FROM innermost
         UNION SELECT 3)
)
SELECT * FROM outermost ORDER BY 1;