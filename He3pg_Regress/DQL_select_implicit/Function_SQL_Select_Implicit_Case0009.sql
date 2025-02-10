-- @testpoint: Regress, Function, Select_Implicit
-- @owner: ruanxiaodong

-- 使用 ORDER BY，引用列位置，成功
SELECT count(*) FROM test_missing_target ORDER BY 1 DESC;
-- 预期结果：
--  count 
-- -------
--     10
-- (1 row)