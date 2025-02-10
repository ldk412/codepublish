-- @testpoint: Regress, Function, DQL_Select_Distinct
-- @owner: zhangrongzhen 
-- 测试用例16：测试 IS DISTINCT FROM 的优化情况，验证 NULL 与 NULL 的比较结果，成功
SELECT NULL IS DISTINCT FROM NULL AS "no";
-- 预期结果：
--  no 
-- ----
--  f

