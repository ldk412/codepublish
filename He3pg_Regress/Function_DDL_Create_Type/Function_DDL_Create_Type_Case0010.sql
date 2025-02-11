-- @testpoint: Regress, Function, DDL_Create_Type
-- @owner: lidiankun

--测试用例10: 测试创建带有输入输出不兼容的自定义类型。预期结果：失败
--Step1: 尝试创建带有输入输出不兼容的自定义类型not_existing_type
CREATE TYPE not_existing_type (INPUT = array_in,
    OUTPUT = array_out,
    ELEMENT = int,
    INTERNALLENGTH = 32);



