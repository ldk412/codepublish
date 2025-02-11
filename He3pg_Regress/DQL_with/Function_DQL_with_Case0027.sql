-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 29：this variant tickled a whole-row-variable bug in 8.4devel（预期成功）

-- this variant tickled a whole-row-variable bug in 8.4devel，预期成功
WITH RECURSIVE t(id, path) AS (
    VALUES(1,ARRAY[]::integer[])
    UNION ALL
    SELECT tree.id, t.path || tree.id
    FROM tree JOIN t ON (tree.parent_id = t.id)
)
SELECT t1.id, t2.path, t2 FROM t AS t1 JOIN t AS t2 ON
(t1.id=t2.id);