-- @testpoint: Regress, Function, Select_Implicit
-- @owner: ruanxiaodong

-- 使用 GROUP BY 和 ORDER BY，但没有目标列，成功
SELECT count(*) FROM test_missing_target GROUP BY test_missing_target.c ORDER BY c;
-- 预期结果：
--  count 
-- -------
--      2
--      1
--      2
--      2
--      2
--      1
-- (6 rows)