-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- 测试 \if ... \endif（基本条件判断）
\if true
  select 'still okay';
\else
  \echo 'should not print #1-2'
\endif
-- 预期结果：成功，输出 'still okay'