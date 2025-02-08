-- @testpoint: Regress, Function, Storage_Without_Oid
-- @owner: huangwei
-- 使用 PREPARE 和 EXECUTE 创建表，预期成功
CREATE TABLE execute_without AS EXECUTE table_source(2);
-- SELECT count(oid) FROM execute_without;  -- 预期失败