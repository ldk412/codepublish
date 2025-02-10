-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- 测试多行标题、换行和换行指示器（设置显示格式）
prepare q as select array_to_string(array_agg(repeat('x',2*n)),E'\n') as "ab

c", array_to_string(array_agg(repeat('y',20-2*n)),E'\n') as "a
bc" from generate_series(1,10) as n(n) group by n>1 order by n>1;
\pset linestyle ascii
\pset expanded off
\pset columns 40
\pset border 0
\pset format unaligned
execute q;
-- 预期结果：成功，输出结果

-- 测试多行标题、换行和换行指示器（格式化为 aligned）
\pset format aligned
execute q;
-- 预期结果：成功，输出结果