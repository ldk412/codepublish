-- @testpoint: Regress, Function, DDL_Create_Type
-- @owner: lidiankun

--测试用例6: 测试创建带有非小写标识符的自定义类型。预期结果：失败
--Step1: 创建shell;
CREATE TYPE case_int42;
--Step1: 尝试创建带有非小写标识符的自定义类型case_int42

CREATE TYPE case_int42 (
	"Internallength" = 4,
	"Input" = int42_in,
	"Output" = int42_out,
	"Alignment" = int4,
	"Default" = 42,
	"Passedbyvalue"
);



