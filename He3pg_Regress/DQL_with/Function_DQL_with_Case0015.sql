-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 17：Some examples with a tree - extract all departments under 'A' with "level" number. Only shows level 2 or more（预期成功）

-- Some examples with a tree - extract all departments under 'A' with "level" number. Only shows level 2 or more，预期成功
WITH RECURSIVE subdepartment(level, id, parent_department, name) AS
(
    SELECT 1, * FROM department WHERE name = 'A'
    UNION ALL
    SELECT sd.level + 1, d.* FROM department AS d, subdepartment AS sd
    WHERE d.parent_department = sd.id
)
SELECT * FROM subdepartment WHERE level >= 2 ORDER BY name;