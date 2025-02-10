-- @testpoint: Regress, Function, Select_Having
-- @owner: ruanxiaodong

-- 没有 GROUP BY 的 HAVING 子句，成功
SELECT min(a), max(a) FROM test_having HAVING min(a) < max(a);
-- 预期结果：
--  min | max 
-- -----+-----
--    0 |   9
-- (1 row)