-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- 测试特殊结果变量（游标分页查询错误）
select 1/(15-unique2) from tenk1 order by unique2 limit 19;
\echo 'error:' :ERROR
\echo 'error code:' :SQLSTATE
\echo 'number of rows:' :ROW_COUNT
\echo 'last error message:' :LAST_ERROR_MESSAGE
\echo 'last error code:' :LAST_ERROR_SQLSTATE
-- 预期结果：失败，输出 'false', '00000', '0', 错误信息和错误代码,'42601'