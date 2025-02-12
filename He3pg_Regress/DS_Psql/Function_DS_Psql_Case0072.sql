-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- 测试 \if ... \endif（无效布尔表达式）
\if invalid boolean expression
	\echo 'will not print #6-1'
\else
	\echo 'will print anyway #6-2'
\endif
-- 预期结果：成功，输出 'will print anyway #6-2'