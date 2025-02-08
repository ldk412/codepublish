-- @testpoint: Regress, Function, Storage_Without_Oid
-- @owner: huangwei
-- 使用 EXECUTE 创建表
CREATE TABLE execute_with AS EXECUTE table_source(1);
SELECT count(*) FROM execute_with;  -- 验证数据存在