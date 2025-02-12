-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例92: 测试ALTER TABLE添加外键约束。预期结果：成功
--Step1: 创建表
CREATE TABLE parent_table (id int PRIMARY KEY);
CREATE TABLE child_table (parent_id int);

--Step2: 添加外键约束
ALTER TABLE child_table ADD CONSTRAINT fk_parent FOREIGN KEY (parent_id) REFERENCES parent_table(id);

--Step3: 插入数据
INSERT INTO parent_table VALUES (1);
INSERT INTO child_table VALUES (1); -- 成功



