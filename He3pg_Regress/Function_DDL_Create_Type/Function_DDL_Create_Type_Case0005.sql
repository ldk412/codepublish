-- @testpoint: Regress, Function, DDL_Create_Type
-- @owner: lidiankun

--测试用例5: 测试自定义类型的默认值。预期结果：成功
--Step1: 创建使用自定义类型的表default_test
CREATE TABLE default_test (f1 text_w_default, f2 int42);

--Step2: 插入默认值
INSERT INTO default_test DEFAULT VALUES;

--Step3: 查询表数据
SELECT * FROM default_test;



