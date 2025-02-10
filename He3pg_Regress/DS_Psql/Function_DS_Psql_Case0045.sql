-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- 测试单行标题和数据（设置显示格式）
prepare q as select repeat('x',2*n) as "0123456789abcdef", repeat('y',20-2*n) as "0123456789" from generate_series(1,10) as n;
\pset linestyle ascii
\pset expanded off
\pset columns 40
\pset border 0
\pset format unaligned
execute q;
-- 预期结果：成功，输出结果