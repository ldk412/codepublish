-- @testpoint: Regress, Function, DQL_Select_Distinct
-- @owner: zhangrongzhen 
-- 测试用例10：测试 IS DISTINCT FROM 的基本用法，验证列值与 NULL 是否不同，成功
SELECT f1, f1 IS DISTINCT FROM NULL AS "not null" FROM disttable;
-- 预期结果：
--  f1 | not null 
-- ----+----------
--   1 | t
--   2 | t
--   3 | t
--     | f

