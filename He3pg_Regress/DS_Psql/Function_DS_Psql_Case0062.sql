-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- 测试特殊字符和格式化输出（更改显示格式为扩展模式）
\pset expanded on
\pset border 0
execute q;
-- 预期结果：成功，输出结果