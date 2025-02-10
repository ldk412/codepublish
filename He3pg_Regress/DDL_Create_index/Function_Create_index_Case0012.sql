-- @testpoint: Regress, Function, Create_index
-- @owner: zhangtao 
-- 用例描述：创建并发唯一索引
-- 设置搜索路径
SET search_path = collate_tests;
CREATE TABLE concur_heap (f1 text, f2 text);

-- 创建并发唯一索引，成功
CREATE UNIQUE INDEX CONCURRENTLY concur_index2 ON concur_heap(f1);

-- 清理测试环境
drop table concur_heap;