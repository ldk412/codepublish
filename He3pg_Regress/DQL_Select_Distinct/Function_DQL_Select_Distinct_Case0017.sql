-- @testpoint: Regress, Function, DQL_Select_Distinct
-- @owner: zhangrongzhen 
-- 测试用例17：测试 IS NOT DISTINCT FROM 的基本用法，验证常量之间的比较结果，成功
SELECT 1 IS NOT DISTINCT FROM 2 AS "no";
-- 预期结果：
--  no 
-- ----
--  f

