-- @testpoint: Regress, Function, DQL_Select_Distinct
-- @owner: zhangrongzhen 
-- 测试用例12：测试 IS DISTINCT FROM 的基本用法，验证列值与列值加 1 是否不同，成功
SELECT f1, f1 IS DISTINCT FROM f1 + 1 AS "not null" FROM disttable;
-- 预期结果：
--  f1 | not null 
-- ----+----------
--   1 | t
--   2 | t
--   3 | t
--     | f



