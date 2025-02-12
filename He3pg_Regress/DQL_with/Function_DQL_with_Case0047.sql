-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 48：Data-modifying statements in WITH - check response to attempt to modify table with same name as a CTE（预期成功）

-- Data-modifying statements in WITH - check response to attempt to modify table with same name as a CTE，预期成功
drop table if exists test;
CREATE TEMP TABLE test (i INT);
WITH test AS (SELECT 42) INSERT INTO test SELECT * FROM test;
SELECT * FROM test;

drop table if exists test;
CREATE TABLE test (a int4);