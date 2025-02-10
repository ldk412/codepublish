-- @testpoint: Regress, Function, DQL_Select_Distinct
-- @owner: zhangrongzhen 
-- 测试用例19：测试 IS NOT DISTINCT FROM 的基本用法，验证常量与 NULL 的比较结果，成功
SELECT 2 IS NOT DISTINCT FROM NULL AS "no";
-- 预期结果：
--  no 
-- ----
--  f

