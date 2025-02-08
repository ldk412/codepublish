-- @testpoint: Regress, Function, SQL_Psql_Crosstab
-- @owner: zhangrongzhen 
-- 测试用例25：创建表并插入重复数据，失败
CREATE TABLE ctv_data (x int, y int, v text);
INSERT INTO ctv_data SELECT 1, x, '*' || x FROM generate_series(1,10) x;
INSERT INTO ctv_data VALUES (1, 10, '*'); -- 插入重复数据
SELECT * FROM ctv_data \crosstabview
-- 预期失败：查询结果包含多个数据值

