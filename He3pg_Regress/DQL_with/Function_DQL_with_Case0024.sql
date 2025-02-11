-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 26：recursive term has sub-UNION（预期成功）

-- recursive term has sub-UNION，预期成功
WITH RECURSIVE t(i,j) AS (
    VALUES (1,2)
    UNION ALL
    SELECT t2.i, t.j+1 FROM
    (SELECT 2 AS i UNION ALL SELECT 3 AS i) AS t2
    JOIN t ON (t2.i = t.i+1))
    SELECT * FROM t;