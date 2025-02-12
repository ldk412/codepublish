-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 41：Data-modifying statements in WITH - INSERT ... RETURNING（预期成功）

-- Data-modifying statements in WITH - INSERT ... RETURNING，预期成功
drop table if exists y;
CREATE TEMPORARY TABLE y (a INTEGER);
INSERT INTO y SELECT generate_series(1, 10);
WITH t AS (
    SELECT a FROM y
)
INSERT INTO y
SELECT a+20 FROM t RETURNING *;