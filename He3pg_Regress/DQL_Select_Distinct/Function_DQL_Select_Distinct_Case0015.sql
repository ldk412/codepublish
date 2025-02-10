-- @testpoint: Regress, Function, DQL_Select_Distinct
-- @owner: zhangrongzhen 
-- 测试用例15：测试 IS DISTINCT FROM 的优化情况，验证常量与 NULL 的比较结果，成功
SELECT 2 IS DISTINCT FROM NULL AS "yes";
-- 预期结果：
--  yes 
-- -----
--  t

