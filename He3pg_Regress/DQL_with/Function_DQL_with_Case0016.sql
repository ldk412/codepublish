-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 18："RECURSIVE" is ignored if the query has no self-reference（预期成功）

-- "RECURSIVE" is ignored if the query has no self-reference，预期成功
WITH RECURSIVE subdepartment AS
(
    SELECT * FROM department WHERE name = 'A'
)
SELECT * FROM subdepartment ORDER BY name;