-- @testpoint: Regress, Function, Select_Implicit
-- @owner: ruanxiaodong

-- 使用 GROUP BY，表达式模糊，成功
SELECT a/2, a/2 FROM test_missing_target
GROUP BY a/2 ORDER BY a/2;
-- 预期结果：
--  ?column? | ?column? 
-- ----------+----------
--         0 |        0
--         1 |        1
--         2 |        2
--         3 |        3
--         4 |        4
-- (5 rows)