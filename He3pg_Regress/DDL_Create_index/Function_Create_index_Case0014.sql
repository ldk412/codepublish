-- @testpoint: Regress, Function, Create_index
-- @owner: zhangtao 
-- 用例描述：创建并发索引失败（事务中）
-- 设置搜索路径
SET search_path = collate_tests;

-- 创建并发索引失败（事务中），失败
BEGIN;
CREATE INDEX CONCURRENTLY concur_index7 ON concur_heap(f1);  --fail
COMMIT;