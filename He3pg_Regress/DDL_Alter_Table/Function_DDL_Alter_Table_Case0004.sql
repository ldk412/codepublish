-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例4: 测试表注释。预期结果：成功
--Step1: 创建表
CREATE TABLE attmp (initial int4);

--Step2: 添加表注释
COMMENT ON TABLE attmp IS 'table comment';

--Step3: 删除表注释
COMMENT ON TABLE attmp IS NULL;

--Step4: 删除表
DROP TABLE attmp;


