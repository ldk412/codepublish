-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 33：forward reference OK（预期成功）

-- forward reference OK，预期成功
WITH RECURSIVE
    x(id) AS (SELECT * FROM y UNION ALL SELECT id+1 FROM x WHERE id < 5),
    y(id) AS (values (1))
 SELECT * FROM x;