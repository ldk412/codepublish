-- @testpoint: Regress, Function, Select_Implicit
-- @owner: ruanxiaodong

-- 使用 ORDER BY，列名模糊，成功
SELECT a, a FROM test_missing_target
ORDER BY a;
-- 预期结果：
--  a | a 
-- ---+---
--  0 | 0
--  1 | 1
--  2 | 2
--  3 | 3
--  4 | 4
--  5 | 5
--  6 | 6
--  7 | 7
--  8 | 8
--  9 | 9
-- (10 rows)