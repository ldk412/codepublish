-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 50：Data-modifying statements in WITH - data-modifying WITH tries to use its own output（预期失败）

-- Data-modifying statements in WITH - data-modifying WITH tries to use its own output，预期失败
WITH RECURSIVE t AS (
    INSERT INTO y
    SELECT * FROM t
)
VALUES(FALSE);
-- ERROR:  recursive query "t" must not contain data-modifying statements