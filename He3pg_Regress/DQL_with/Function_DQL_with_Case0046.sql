-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 47：Data-modifying statements in WITH - check response to attempt to modify CTE relation（预期失败）

-- Data-modifying statements in WITH - check response to attempt to modify CTE relation，预期失败
drop table if exists test;
WITH test AS (SELECT 42) INSERT INTO test VALUES (1);
-- ERROR:  relation "test" does not exist

-- rollback test
CREATE TABLE test (a int4);