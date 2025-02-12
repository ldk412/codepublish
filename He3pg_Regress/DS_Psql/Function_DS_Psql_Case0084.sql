-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- 测试变量和特殊变量（SQL 查询）
SELECT :{?i} AS i_is_defined;
-- 预期结果：成功，输出 'f'
SELECT NOT :{?no_such_var} AS no_such_var_is_not_defined;
-- 预期结果：成功，输出 't'