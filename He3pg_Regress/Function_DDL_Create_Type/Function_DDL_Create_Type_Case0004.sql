-- @testpoint: Regress, Function, DDL_Create_Type
-- @owner: lidiankun

--测试用例4: 测试“新式”方法创建自定义类型。预期结果：成功
--Step1: 创建壳类型int42
DROP TYPE IF EXISTS int42;
CREATE TYPE int42;

--Step2: 创建壳类型text_w_default
CREATE TYPE text_w_default;

--Step3: 创建int42的输入输出函数
drop routine if exists int42_in(cstring);
drop routine if exists int42_out(int42);
CREATE FUNCTION int42_in(cstring)
   RETURNS int42
   AS 'int4in'
   LANGUAGE internal STRICT IMMUTABLE;
/
CREATE FUNCTION int42_out(int42)
   RETURNS cstring
   AS 'int4out'
   LANGUAGE internal STRICT IMMUTABLE;
/
--Step4: 创建text_w_default的输入输出函数
CREATE FUNCTION text_w_default_in(cstring)
   RETURNS text_w_default
   AS 'textin'
   LANGUAGE internal STRICT IMMUTABLE;
/
CREATE FUNCTION text_w_default_out(text_w_default)
   RETURNS cstring
   AS 'textout'
   LANGUAGE internal STRICT IMMUTABLE;
/
--Step5: 完整定义int42类型
CREATE TYPE int42 (
   internallength = 4,
   input = int42_in,
   output = int42_out,
   alignment = int4,
   default = 42,
   passedbyvalue
);

--Step6: 完整定义text_w_default类型
CREATE TYPE text_w_default (
   internallength = variable,
   input = text_w_default_in,
   output = text_w_default_out,
   alignment = int4,
   default = 'zippo'
);




