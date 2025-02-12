-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 15：Some examples with a tree - extract all departments under 'A'（预期成功）

-- Some examples with a tree - extract all departments under 'A'，预期成功
WITH RECURSIVE subdepartment AS
(
    SELECT name as root_name, * FROM department WHERE name = 'A'
    UNION ALL
    SELECT sd.root_name, d.* FROM department AS d, subdepartment AS sd
    WHERE d.parent_department = sd.id
)
SELECT * FROM subdepartment ORDER BY name;