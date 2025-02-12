-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 44：Data-modifying statements in WITH - forward reference（预期成功）

-- Data-modifying statements in WITH - forward reference，预期成功
drop table if exists y;
CREATE TEMPORARY TABLE y (a INTEGER);
INSERT INTO y SELECT generate_series(1, 10);
WITH RECURSIVE t AS (
    INSERT INTO y
    SELECT a+5 FROM t2 WHERE a > 5
    RETURNING *
), t2 AS (
    UPDATE y SET a=a-11 RETURNING *
)
SELECT * FROM t
UNION ALL
SELECT * FROM t2;