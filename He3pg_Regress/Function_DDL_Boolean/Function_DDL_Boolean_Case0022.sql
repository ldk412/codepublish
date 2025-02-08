-- @testpoint: Regress, Function, DDL_Boolean
-- @owner: lidiankun

--测试用例22: 测试布尔值在全文搜索中的使用。预期结果：成功
--Step 1: 创建一个表并插入布尔值
CREATE TABLE test_tsvector_table (b bool, ts tsvector);
INSERT INTO test_tsvector_table (b, ts) VALUES (true, to_tsvector('english', 'test document'));

--Step 2: 测试布尔值在全文搜索中的行为
SELECT b, ts @@ to_tsquery('english', 'test') FROM test_tsvector_table WHERE b = true;



