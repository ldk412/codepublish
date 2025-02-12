-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 45：Data-modifying statements in WITH - unconditional DO INSTEAD rule（预期成功）

-- Data-modifying statements in WITH - unconditional DO INSTEAD rule，预期成功
drop table if exists y;
CREATE TEMPORARY TABLE y (a INTEGER);
INSERT INTO y SELECT generate_series(1, 10);
CREATE RULE y_rule AS ON DELETE TO y DO INSTEAD
    INSERT INTO y VALUES(42) RETURNING *;
WITH t AS (
    DELETE FROM y RETURNING *
)
SELECT * FROM t;