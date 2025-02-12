-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 53：Data-modifying statements in WITH - most variants of rules aren't allowed（预期失败）

-- Data-modifying statements in WITH - most variants of rules aren't allowed，预期失败
drop table if exists y;
CREATE TEMPORARY TABLE y (a INTEGER);
CREATE RULE y_rule AS ON INSERT TO y WHERE a=0 DO INSTEAD DELETE FROM y;
WITH t AS (
    INSERT INTO y VALUES(0)
)
VALUES(FALSE);
-- ERROR: conditional  DO INSTEAD rules are not supported for data-modifying statements in WITH