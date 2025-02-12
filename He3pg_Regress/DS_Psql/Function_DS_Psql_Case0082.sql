-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- 测试变量和特殊变量（检查变量是否定义）
\set i 1
\if :{?i}
  \echo '#9-1 ok, variable i is defined'
\else
  \echo 'should not print #9-2'
\endif
-- 预期结果：成功，输出 '#9-1 ok, variable i is defined'