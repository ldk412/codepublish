-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- 测试特殊结果变量（成功查询）
SELECT 1 AS stuff UNION SELECT 2;
\echo 'error:' :ERROR
\echo 'error code:' :SQLSTATE
\echo 'number of rows:' :ROW_COUNT
-- 预期结果：成功，输出 'false', '00000', '2'