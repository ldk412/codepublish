-- @testpoint: Regress, Function, DDL_Create_Type
-- @owner: lidiankun

--测试用例30: 测试自定义类型的视图。预期结果：成功
--Step1: 创建自定义类型
DROP TYPE IF EXISTS custom_type CASCADE;
CREATE TYPE custom_type AS (value INT);

--Step2: 创建表
DROP TABLE IF EXISTS custom_table CASCADE;
CREATE TABLE custom_table (col custom_type);

--Step3: 插入数据
INSERT INTO custom_table VALUES (ROW(1)::custom_type);

--Step4: 创建视图
CREATE VIEW custom_view AS SELECT (col).value FROM custom_table;

--Step5: 查询视图数据
SELECT * FROM custom_view;






