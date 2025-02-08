-- @testpoint: Regress, Function, DDL_Boolean
-- @owner: lidiankun

--测试用例30: 测试布尔值在全文搜索配置中的使用。预期结果：成功
--Step 1: 创建一个全文搜索配置并插入布尔值
CREATE TEXT SEARCH CONFIGURATION test_ts_config (COPY = pg_catalog.english);
ALTER TEXT SEARCH CONFIGURATION test_ts_config ALTER MAPPING FOR asciiword WITH simple;
CREATE TABLE test_ts_config_table (b bool, ts tsvector);
INSERT INTO test_ts_config_table (b, ts) VALUES (true, to_tsvector('test_ts_config', 'test document'));

--Step 2: 测试布尔值在全文搜索配置中的行为
SELECT b, ts @@ to_tsquery('test_ts_config', 'test') FROM test_ts_config_table WHERE b = true;



