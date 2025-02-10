-- @testpoint: Regress, Function, Create_index
-- @owner: zhangtao 
-- 用例描述：创建表达式索引

-- 设置搜索路径
SET search_path = collate_tests;
CREATE TABLE func_index_heap (f1 text, f2 text);

-- 创建表达式索引，成功
CREATE UNIQUE INDEX func_index_index on func_index_heap ((f1 || f2) text_ops);

-- 清理测试环境
DROP table func_index_heap;

