-- @testpoint: Regress, Function, DDL_Create_Index
-- @owner: lidiankun

--测试用例8: 测试创建 GIN 索引。预期结果：成功
--Step 1: 创建测试表
CREATE TABLE test_gin (data jsonb);

--Step 2: 插入测试数据
INSERT INTO test_gin (data) VALUES ('{"name": "Alice"}'::jsonb), ('{"name": "Bob"}'::jsonb);

--Step 3: 创建 GIN 索引
CREATE INDEX idx_gin ON test_gin USING gin (data);



