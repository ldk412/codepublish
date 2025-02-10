-- @testpoint: Regress, Function, Select_Having
-- @owner: ruanxiaodong

-- 验证不扫描表的情况，成功
SELECT 1 AS one FROM test_having WHERE 1/a = 1 HAVING 1 < 2;
-- 预期结果：
--  one 
-- -----
--    1
-- (1 row)