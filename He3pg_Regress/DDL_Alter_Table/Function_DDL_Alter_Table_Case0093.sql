-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例93: 测试ALTER TABLE添加外键约束（失败案例）。预期结果：失败
--Step1: 创建表
DROP TABLE IF EXISTS  parent_table CASCADE;
CREATE TABLE parent_table (id int PRIMARY KEY);
DROP TABLE IF EXISTS  child_table  CASCADE;
CREATE TABLE child_table (parent_id int);

--Step2: 尝试添加外键约束（应失败）
ALTER TABLE child_table ADD CONSTRAINT fk_parent FOREIGN KEY (parent_id) REFERENCES parent_table(nonexistent_id); -- 应失败



