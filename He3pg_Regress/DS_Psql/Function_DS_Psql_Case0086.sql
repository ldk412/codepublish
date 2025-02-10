-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- 测试 SHOW_CONTEXT（设置为 errors）
\set SHOW_CONTEXT errors
do $$
begin
  raise notice 'foo';
  raise exception 'bar';
end $$;
-- 预期结果：成功，输出 NOTICE 和 ERROR，并在 ERROR 中显示上下文