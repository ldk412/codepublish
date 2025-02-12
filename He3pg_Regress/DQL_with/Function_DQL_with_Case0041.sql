-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 43：Data-modifying statements in WITH - DELETE ... RETURNING（预期成功）

-- Data-modifying statements in WITH - DELETE ... RETURNING，预期成功
drop table if exists y;
CREATE TEMPORARY TABLE y (a INTEGER);
INSERT INTO y SELECT generate_series(1, 10);
WITH t AS (
    DELETE FROM y
    WHERE a <= 10
    RETURNING *
)
SELECT * FROM t;