-- @testpoint: Regress, Function, Select_Implicit
-- @owner: ruanxiaodong

-- 使用 GROUP BY 和 ORDER BY，目标列相同，成功
SELECT count(*) FROM test_missing_target GROUP BY b ORDER BY b;
-- 预期结果：
--  count 
-- -------
--      1
--      2
--      3
--      4
-- (4 rows)