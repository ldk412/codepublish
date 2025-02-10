-- @testpoint: Regress, Function, DQL_Select_Distinct
-- @owner: zhangrongzhen 
-- 测试用例20：测试 IS NOT DISTINCT FROM 的基本用法，验证 NULL 与 NULL 的比较结果，成功
SELECT NULL IS NOT DISTINCT FROM NULL AS "yes";
-- 预期结果：
--  yes 
-- -----
--  t