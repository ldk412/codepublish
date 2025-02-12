-- @testpoint: Regress, Function, DDL_create_cast
-- @owner: xuhaixia 
-- 创建自定义类型，成功
CREATE TYPE casttesttype;

-- 创建输入函数，成功
CREATE FUNCTION casttesttype_in(cstring)
   RETURNS casttesttype
   AS 'textin'
   LANGUAGE internal STRICT IMMUTABLE;

-- 创建输出函数，成功
CREATE FUNCTION casttesttype_out(casttesttype)
   RETURNS cstring
   AS 'textout'
   LANGUAGE internal STRICT IMMUTABLE;

-- 完整定义自定义类型，成功
CREATE TYPE casttesttype (
   internallength = variable,
   input = casttesttype_in,
   output = casttesttype_out,
   alignment = int4
);