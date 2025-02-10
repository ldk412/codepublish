-- @testpoint: Regress, Function, Create_index
-- @owner: zhangtao 
-- 用例描述：创建索引失败（不支持的列类型）
-- 设置搜索路径
SET search_path = collate_tests;
CREATE TABLE func_index_heap (f1 text, f2 text);


-- 创建索引失败（不支持的列类型），失败
CREATE INDEX ON func_index_heap ((f1 || f2), (row(f1, f2)));  --fail

--清理环境
drop table  func_index_heap;