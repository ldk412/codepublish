-- @testpoint: Regress, Function, SQL_Regex
-- @owner: zhangrongzhen 
-- 测试用例93：测试在前瞻断言中使用回溯引用，失败
-- 在前瞻断言中，不支持使用回溯引用
SELECT 'xyz' ~ 'x(\w)(?=(\1))';
-- 预期结果：ERROR: invalid regular expression: invalid backreference number

