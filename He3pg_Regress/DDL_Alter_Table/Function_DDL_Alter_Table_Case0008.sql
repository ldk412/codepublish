-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例8: 测试索引重命名。预期结果：成功
--Step1: 创建表
CREATE TABLE attmp (initial int4);

--Step2: 创建索引
CREATE INDEX attmp_idx ON attmp (initial);

--Step3: 重命名索引
ALTER INDEX attmp_idx RENAME TO attmp_idx_new;

--Step4: 验证重命名
\d+ attmp_idx_new

--Step5: 删除表和索引
DROP TABLE attmp;


