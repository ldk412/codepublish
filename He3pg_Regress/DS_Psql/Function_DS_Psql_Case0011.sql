-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- \gx 在 FETCH_COUNT 模式下
\set FETCH_COUNT 1
SELECT 1 as one, 2 as two \g
-- 预期结果：成功，输出结果
--  one | two
-- -----+-----
--    1 |   2
-- (1 row)
