-- @testpoint: Regress, Function, Create_index
-- @owner: zhangtao 
-- 用例描述：创建包含列的唯一索引
-- 设置搜索路径
SET search_path = collate_tests;
CREATE TABLE covering_index_heap (f1 int, f2 int, f3 text);

-- 创建包含列的唯一索引，成功
CREATE UNIQUE INDEX covering_index_index on covering_index_heap (f1,f2) INCLUDE(f3);

--清理环境
drop table covering_index_heap;