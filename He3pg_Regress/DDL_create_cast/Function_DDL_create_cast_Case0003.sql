-- @testpoint: Regress, Function, DDL_create_cast
-- @owner: xuhaixia 
-- 创建显式类型转换（二进制强制），成功
CREATE CAST (text AS casttesttype) WITHOUT FUNCTION;

-- 测试函数调用，预期失败（类型转换需要显式指定）
SELECT casttestfunc('foo'::text);
-- 预期错误：ERROR: function casttestfunc(text) does not exist
-- 预期提示：HINT: No function matches the given name and argument types. You might need to add explicit type casts.

-- 测试显式类型转换，成功
SELECT casttestfunc('foo'::text::casttesttype);
-- 预期结果：
--  casttestfunc 
-- --------------
--             1
-- (1 row)