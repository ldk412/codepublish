-- @testpoint: Regress, Function, Select_Implicit
-- @owner: ruanxiaodong

-- 使用 GROUP BY 和 ORDER BY，成功
SELECT c, count(*) FROM test_missing_target GROUP BY test_missing_target.c ORDER BY c;
-- 预期结果：
--     c     | count 
-- ----------+-------
--  ABAB     |     2
--  bbbb     |     1
--  cccc     |     2
--  CCCC     |     2
--  BBBB     |     2
--  XXXX     |     1
-- (6 rows)