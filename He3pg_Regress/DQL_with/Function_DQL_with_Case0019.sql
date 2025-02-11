-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 21：via a VIEW（预期成功）

-- via a VIEW，预期成功
CREATE TEMPORARY VIEW vsubdepartment AS
    WITH RECURSIVE subdepartment AS
    (
        SELECT * FROM department WHERE name = 'A'
        UNION ALL
        SELECT d.* FROM department AS d, subdepartment AS sd
        WHERE d.parent_department = sd.id
    )
    SELECT * FROM subdepartment;
SELECT * FROM vsubdepartment ORDER BY name;