-- @testpoint: Regress, Function, Create_index
-- @owner: zhangtao 
-- 用例描述：创建表达式并发索引

-- 设置搜索路径
SET search_path = collate_tests;
CREATE TABLE concur_heap (f1 text, f2 text);


-- 创建表达式并发索引，成功
CREATE INDEX CONCURRENTLY concur_index4 on concur_heap(f2) WHERE f1='a';

-- 清理测试环境
drop table concur_heap;