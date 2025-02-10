-- @testpoint: Regress, Function, DDL_Create_Index
-- @owner: lidiankun

--测试用例7: 测试创建 BRIN 索引。预期结果：成功
--Step 1: 创建测试表
CREATE TABLE test_brin (id int);

--Step 2: 插入测试数据
INSERT INTO test_brin (id) VALUES (1), (2), (3);

--Step 3: 创建 BRIN 索引
CREATE INDEX idx_brin ON test_brin USING brin (id);



