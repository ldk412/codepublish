-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- \g 在 FETCH_COUNT 模式下
SELECT 3 as three, 4 as four \gx
-- 预期结果：成功，输出结果
-- -[ RECORD 1 ]
-- three | 3
-- four  | 4
