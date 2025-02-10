-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- 测试 SHOW_CONTEXT（设置为 always）
\set SHOW_CONTEXT always
do $$
begin
  raise notice 'foo';
  raise exception 'bar';
end $$;
-- 预期结果：成功，输出 NOTICE 和 ERROR，并在两者中都显示上下文