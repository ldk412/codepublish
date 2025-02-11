-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 49：Data-modifying statements in WITH - check EXPLAIN VERBOSE for a wCTE with RETURNING（预期成功）

-- Data-modifying statements in WITH - check EXPLAIN VERBOSE for a wCTE with RETURNING，预期成功
EXPLAIN (VERBOSE, COSTS OFF)
WITH wcte AS ( INSERT INTO int8_tbl VALUES ( 42, 47 ) RETURNING q2 )
DELETE FROM a USING wcte WHERE aa = q2;