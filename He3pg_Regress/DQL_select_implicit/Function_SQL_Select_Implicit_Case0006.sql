-- @testpoint: Regress, Function, Select_Implicit
-- @owner: ruanxiaodong

-- 使用 GROUP BY 和 ORDER BY，目标列相同，使用关系名，成功
SELECT test_missing_target.b, count(*)
FROM test_missing_target GROUP BY b ORDER BY b;
-- 预期结果：
--  b | count 
-- ---+-------
--  1 |     1
--  2 |     2
--  3 |     3
--  4 |     4
-- (4 rows)