-- @testpoint: Regress, Function, Select_Implicit
-- @owner: ruanxiaodong

-- 使用 GROUP BY，引用列位置，成功
SELECT c, count(*) FROM test_missing_target GROUP BY 1 ORDER BY 1;
-- 预期结果：
--     c     | count 
-- ----------+-------
--  ABAB     |     2
--  bbbb     |     1
--  BBBB     |     2
--  cccc     |     2
--  CCCC     |     2
--  XXXX     |     1
-- (6 rows)