-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- 测试 \if ... \endif（基本条件判断）
\if true
  select 'okay';
  select 'still okay';
\else
  not okay;
  still not okay;
\endif
-- 预期结果：成功，输出 'okay'