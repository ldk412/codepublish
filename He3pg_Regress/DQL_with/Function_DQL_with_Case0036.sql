-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 38：This test will fail with the old implementation of PARAM_EXEC parameter assignment（预期成功）

-- This test will fail with the old implementation of PARAM_EXEC parameter assignment，预期成功
with
A as ( select q2 as id, (select q1) as x from int8_tbl ),
B as ( select id, row_number() over (partition by id) as r from A ),
C as ( select A.id, array(select B.id from B where B.id = A.id) from A )
select * from C;