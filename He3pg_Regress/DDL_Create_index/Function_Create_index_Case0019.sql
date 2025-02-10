-- @testpoint: Regress, Function, Create_index
-- @owner: zhangtao 
-- 用例描述：创建索引失败（并发索引在分区表上）
-- 设置搜索路径
SET search_path = collate_tests;


-- 创建索引失败（并发索引在分区表上），失败
CREATE TABLE cwi_test(a int) PARTITION BY hash (a);
CREATE UNIQUE INDEX CONCURRENTLY cwi_test_a_idx ON cwi_test (a);  --fail

--清理环境
drop table cwi_test;
