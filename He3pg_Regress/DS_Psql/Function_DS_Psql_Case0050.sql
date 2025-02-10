-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- 测试单行标题和数据（更改显示格式为扩展模式）
\pset expanded on
\pset columns 30
\pset border 0
\pset format unaligned
execute q;
-- 预期结果：成功，输出结果