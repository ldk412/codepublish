-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例6: 测试表重命名。预期结果：成功
--Step1: 创建表
CREATE TABLE attmp (initial int4);

--Step2: 重命名表
ALTER TABLE attmp RENAME TO attmp_new;

--Step3: 验证重命名
SELECT * FROM attmp_new;

--Step4: 删除表
DROP TABLE attmp_new;


