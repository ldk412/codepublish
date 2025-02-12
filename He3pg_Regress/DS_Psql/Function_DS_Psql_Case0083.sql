-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- 测试变量和特殊变量（检查变量是否未定义）
\if :{?no_such_variable}
  \echo 'should not print #10-1'
\else
  \echo '#10-2 ok, variable no_such_variable is not defined'
\endif
-- 预期结果：成功，输出 '#10-2 ok, variable no_such_variable is not defined'