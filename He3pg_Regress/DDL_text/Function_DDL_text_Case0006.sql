-- @testpoint: Regress, Function, DDL_text
-- @owner:jiamin
-- 测试隐式类型转换失败（8.3版本后移除大部分隐式转换），预期失败
select length(42);
-- ERROR: function length(integer) does not exist