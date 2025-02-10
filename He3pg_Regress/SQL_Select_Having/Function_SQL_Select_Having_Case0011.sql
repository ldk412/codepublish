-- @testpoint: Regress, Function, Select_Having
-- @owner: ruanxiaodong

-- 极端情况：不需要扫描表，成功
SELECT 1 AS one FROM test_having HAVING 1 < 2;
-- 预期结果：
--  one 
-- -----
--    1
-- (1 row)