-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- 测试特殊结果变量（游标分页查询）
\set FETCH_COUNT 10
select unique2 from tenk1 order by unique2 limit 19;
\echo 'error:' :ERROR
\echo 'error code:' :SQLSTATE
\echo 'number of rows:' :ROW_COUNT
-- 预期结果：成功，输出 'false', '00000', '19'--没有数据就是'0'