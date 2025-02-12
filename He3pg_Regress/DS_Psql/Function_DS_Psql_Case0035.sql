-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- 测试多行标题、换行和换行指示器（格式化为 wrapped）
\pset format wrapped
execute q;
-- 预期结果：成功，输出结果