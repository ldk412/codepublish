-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 37：test WITH attached to intermediate-level set operation - fail（预期失败）

-- test WITH attached to intermediate-level set operation - fail，预期失败
WITH RECURSIVE outermost(x) AS (
  WITH innermost as (SELECT 2 FROM outermost) -- fail
    SELECT * FROM innermost
    UNION SELECT * from outermost
)
SELECT * FROM outermost ORDER BY 1;
-- ERROR:  recursive reference to query "outermost" must not appear within a subquery