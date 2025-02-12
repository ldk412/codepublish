-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- 测试 \if ... \elif ... \else（多条件判断）
\if false
	\echo 'should not print #2-1'
\elif 0
	\echo 'should not print #2-2'
\elif no
	\echo 'should not print #2-3'
\elif off
	\echo 'should not print #2-4'
\else
	\echo 'all false'
\endif
-- 预期结果：成功，输出 'all false'