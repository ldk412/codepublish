-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 35：test WITH attached to intermediate-level set operation - fail（预期失败）

-- test WITH attached to intermediate-level set operation - fail，预期失败
WITH outermost(x) AS (
  SELECT 1
  UNION (WITH innermost as (SELECT 2)
         SELECT * FROM outermost  -- fail
         UNION SELECT * FROM innermost)
)
SELECT * FROM outermost ORDER BY 1;
-- ERROR:  relation "outermost" does not exist