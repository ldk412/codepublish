-- @testpoint: Regress, Function, DDL_Create_Index
-- @owner: lidiankun

--测试用例9: 测试创建哈希索引。预期结果：成功
--Step 1: 创建测试表
CREATE TABLE test_hash (id int);

--Step 2: 插入测试数据
INSERT INTO test_hash (id) VALUES (1), (2), (3);

--Step 3: 创建哈希索引
CREATE INDEX idx_hash ON test_hash USING hash (id);




