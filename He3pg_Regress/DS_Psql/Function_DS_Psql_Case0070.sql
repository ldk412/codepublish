-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- 测试 \if ... \else（简单条件判断）
\if true
	\echo 'first thing true'
\else
	\echo 'should not print #3-1'
\endif
-- 预期结果：成功，输出 'first thing true'