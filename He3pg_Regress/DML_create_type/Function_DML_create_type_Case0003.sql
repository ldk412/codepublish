-- @testpoint: Regress, Function, DML_create_type
-- @owner: xuhaixia 
-- 创建壳类型 int42 和 text_w_default，成功
CREATE TYPE int42;
CREATE TYPE text_w_default;

-- 创建 int42 的输入和输出函数，成功
CREATE FUNCTION int42_in(cstring)
   RETURNS int42
   AS 'int4in'
   LANGUAGE internal STRICT IMMUTABLE;
NOTICE:  return type int42 is only a shell

CREATE FUNCTION int42_out(int42)
   RETURNS cstring
   AS 'int4out'
   LANGUAGE internal STRICT IMMUTABLE;
NOTICE:  argument type int42 is only a shell

-- 创建 text_w_default 的输入和输出函数，成功
CREATE FUNCTION text_w_default_in(cstring)
   RETURNS text_w_default
   AS 'textin'
   LANGUAGE internal STRICT IMMUTABLE;
NOTICE:  return type text_w_default is only a shell

CREATE FUNCTION text_w_default_out(text_w_default)
   RETURNS cstring
   AS 'textout'
   LANGUAGE internal STRICT IMMUTABLE;
NOTICE:  argument type text_w_default is only a shell

-- 完整定义类型 int42 和 text_w_default，成功
CREATE TYPE int42 (
   internallength = 4,
   input = int42_in,
   output = int42_out,
   alignment = int4,
   default = 42,
   passedbyvalue
);

CREATE TYPE text_w_default (
   internallength = variable,
   input = text_w_default_in,
   output = text_w_default_out,
   alignment = int4,
   default = 'zippo'
);

-- 创建表 default_test，成功
CREATE TABLE default_test (f1 text_w_default, f2 int42);

-- 插入默认值到表 default_test，成功
INSERT INTO default_test DEFAULT VALUES;

-- 查询表 default_test，成功
SELECT * FROM default_test;
-- 输出：
--   f1   | f2 
-- -------+----
--  zippo | 42
-- (1 row)