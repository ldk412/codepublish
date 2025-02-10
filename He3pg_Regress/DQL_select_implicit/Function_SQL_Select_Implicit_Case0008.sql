-- @testpoint: Regress, Function, Select_Implicit
-- @owner: ruanxiaodong

-- 使用 GROUP BY 和 ORDER BY，ORDER BY 降序，成功
SELECT count(*) FROM test_missing_target GROUP BY b ORDER BY b DESC;
-- 预期结果：
--  count 
-- -------
--      4
--      3
--      2
--      1
-- (4 rows)