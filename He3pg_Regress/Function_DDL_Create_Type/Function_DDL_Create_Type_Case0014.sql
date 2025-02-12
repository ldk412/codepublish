-- @testpoint: Regress, Function, DDL_Create_Type
-- @owner: lidiankun

--测试用例14: 清理测试环境。预期结果：成功
--Step1: 删除表default_test
DROP TABLE default_test;

--Step2: 删除复合类型default_test_row
DROP TYPE default_test_row CASCADE;

--Step3: 删除自定义类型
DROP TYPE widget CASCADE;
DROP TYPE IF EXISTS city_budget CASCADE;
DROP TYPE IF EXISTS int42 CASCADE;
DROP TYPE IF EXISTS text_w_default CASCADE;
DROP TYPE IF EXISTS myshell CASCADE;



