-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例10: 测试约束重命名。预期结果：成功
--Step1: 创建表
CREATE TABLE attmp (initial int4);

--Step2: 添加约束
ALTER TABLE attmp ADD CONSTRAINT initial_check CHECK (initial > 0);

--Step3: 重命名约束
ALTER TABLE attmp RENAME CONSTRAINT initial_check TO initial_check_new;

--Step4: 删除表
DROP TABLE attmp;


