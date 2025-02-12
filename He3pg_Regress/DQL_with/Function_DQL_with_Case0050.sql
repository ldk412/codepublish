-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 51：Data-modifying statements in WITH - no RETURNING in a referenced data-modifying WITH（预期失败）

-- Data-modifying statements in WITH - no RETURNING in a referenced data-modifying WITH，预期失败
drop table if exists y;
CREATE TEMPORARY TABLE y (a INTEGER);
WITH t AS (
    INSERT INTO y VALUES(0)
)
SELECT * FROM t;
-- ERROR:  WITH query "t" does not have a RETURNING clause