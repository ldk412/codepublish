-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 更改文本搜索配置的模式，预期失败（名称冲突）
ALTER TEXT SEARCH CONFIGURATION alt_ts_conf2 SET SCHEMA alt_nsp2;  -- failed (name conflict)
-- ERROR:  text search configuration "alt_ts_conf2" already exists in schema "alt_nsp2"