-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- 测试 SHOW_CONTEXT（设置为 never）
\set SHOW_CONTEXT never
do $$
begin
  raise notice 'foo';
  raise exception 'bar';
end $$;
-- 预期结果：成功，输出 NOTICE 和 ERROR，但不显示上下文