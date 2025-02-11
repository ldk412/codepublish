-- @testpoint: Regress, Function, DDL_Create_Type
-- @owner: lidiankun

--测试用例1: 测试“旧式”方法创建自定义类型。预期结果：成功
-- Step 1: 创建外壳类型
CREATE TYPE widget;

-- Step 2: 创建输入/输出函数
CREATE FUNCTION int42_in1(cstring)
    RETURNS widget
AS 'int4in'
    LANGUAGE internal STRICT IMMUTABLE;
/
CREATE FUNCTION int42_out1(widget)
    RETURNS cstring
AS 'int4out'
    LANGUAGE internal STRICT IMMUTABLE;
/
-- Step 3: 完成类型创建
CREATE TYPE widget (
                       internallength = 24,
                       typmod_in = numerictypmodin,
                       typmod_out = numerictypmodout,
                       alignment = double,
                       input = int42_in1,
                       output = int42_out1
                   );



drop function int42_in(cstring) cascade;
drop function   int42_out(int42) cascade;


