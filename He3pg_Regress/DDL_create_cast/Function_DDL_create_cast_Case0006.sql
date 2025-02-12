-- @testpoint: Regress, Function, DDL_create_cast
-- @owner: xuhaixia 
-- 删除输入/输出转换类型转换，成功
DROP CAST (int4 AS casttesttype);

-- 创建类型转换函数，成功
CREATE FUNCTION int4_casttesttype(int4) RETURNS casttesttype LANGUAGE SQL AS
$$ SELECT ('foo'::text || $1::text)::casttesttype; $$;

-- 创建带函数的类型转换，成功
CREATE CAST (int4 AS casttesttype) WITH FUNCTION int4_casttesttype(int4) AS IMPLICIT;

-- 测试整数到自定义类型的转换，成功
SELECT 1234::int4::casttesttype;
-- 预期结果：
--  casttesttype 
-- --------------
--  foo1234
-- (1 row)