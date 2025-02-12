-- @testpoint: Regress, Function, DDL_create_cast
-- @owner: xuhaixia 
-- 删除显式类型转换，成功
DROP CAST (text AS casttesttype);

-- 创建隐式类型转换（二进制强制），成功
CREATE CAST (text AS casttesttype) WITHOUT FUNCTION AS IMPLICIT;

-- 测试函数调用，成功
SELECT casttestfunc('foo'::text);
-- 预期结果：
--  casttestfunc 
-- --------------
--             1
-- (1 row)