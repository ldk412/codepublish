-- @testpoint: Regress, Function, Create_index
-- @owner: zhangtao 
-- 用例描述：创建索引失败（并发索引在事务中）
-- 设置搜索路径
SET search_path = collate_tests;


-- 创建索引失败（并发索引在事务中），失败
BEGIN;
CREATE INDEX CONCURRENTLY concur_index7 ON concur_heap(f1);  --fail
COMMIT;