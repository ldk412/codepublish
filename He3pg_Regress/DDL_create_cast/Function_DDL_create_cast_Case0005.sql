-- @testpoint: Regress, Function, DDL_create_cast
-- @owner: xuhaixia 
-- 测试整数到自定义类型的转换，预期失败（没有类型转换）
SELECT 1234::int4::casttesttype;
-- 预期错误：ERROR: cannot cast type integer to casttesttype

-- 创建输入/输出转换类型转换，成功
CREATE CAST (int4 AS casttesttype) WITH INOUT;

-- 测试整数到自定义类型的转换，成功
SELECT 1234::int4::casttesttype;
-- 预期结果：
--  casttesttype 
-- --------------
--  1234
-- (1 row)