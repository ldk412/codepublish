-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例97: 测试ALTER TABLE删除外键约束。预期结果：成功
--Step1: 创建表
DROP TABLE IF EXISTS  parent_table CASCADE;
DROP TABLE IF EXISTS  child_table  CASCADE;
CREATE TABLE parent_table (id int PRIMARY KEY);
CREATE TABLE child_table (parent_id int);

--Step2: 添加外键约束
ALTER TABLE child_table ADD CONSTRAINT fk_parent FOREIGN KEY (parent_id) REFERENCES parent_table(id);

--Step3: 删除外键约束
ALTER TABLE child_table DROP CONSTRAINT fk_parent;

--Step4: 验证外键约束已删除
SELECT * FROM pg_constraint WHERE conname = 'fk_parent'; -- 应返回空结果



