-- @testpoint: Regress, Function, Create_index
-- @owner: zhangtao 
-- 用例描述：创建索引失败（系统列用于谓词）
-- 设置搜索路径
SET search_path = collate_tests;
CREATE TABLE oid_table (a INT)


-- 创建索引失败（系统列用于谓词），失败
CREATE INDEX ON oid_table (a) WHERE ctid >= '(1000,0)';  --fail

--清理环境
drop table oid_table;