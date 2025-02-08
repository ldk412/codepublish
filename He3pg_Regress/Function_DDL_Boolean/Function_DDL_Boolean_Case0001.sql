-- @testpoint: Regress, Function, DDL_Boolean
-- @owner: lidiankun

--测试用例1: 测试布尔值的基本输入语法和逻辑运算。预期结果：成功
--Step 1: 测试布尔值的输入语法
SELECT true AS true;
SELECT false AS false;
SELECT bool 't' AS true;
SELECT bool '   f           ' AS false;
SELECT bool 'true' AS true;
SELECT bool 'false' AS false;
SELECT bool 'y' AS true;
SELECT bool 'yes' AS true;
SELECT bool 'n' AS false;
SELECT bool 'no' AS false;
SELECT bool 'on' AS true;
SELECT bool 'off' AS false;
SELECT bool 'of' AS false;
SELECT bool '1' AS true;
SELECT bool '0' AS false;


--Step 2: 测试布尔值的逻辑运算
SELECT bool 't' or bool 'f' AS true;
SELECT bool 't' and bool 'f' AS false;
SELECT not bool 'f' AS true;
SELECT bool 't' = bool 'f' AS false;
SELECT bool 't' <> bool 'f' AS true;
SELECT bool 't' > bool 'f' AS true;
SELECT bool 't' >= bool 'f' AS true;
SELECT bool 'f' < bool 't' AS true;
SELECT bool 'f' <= bool 't' AS true;

--Step 3: 测试布尔值与文本的显式转换
SELECT 'TrUe'::text::boolean AS true, 'fAlse'::text::boolean AS false;
SELECT '    true   '::text::boolean AS true,
       '     FALSE'::text::boolean AS false;
SELECT true::boolean::text AS true, false::boolean::text AS false;

