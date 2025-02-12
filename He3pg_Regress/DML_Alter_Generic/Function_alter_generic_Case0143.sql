-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 重命名文本搜索配置，预期失败（名称冲突）
ALTER TEXT SEARCH CONFIGURATION alt_ts_conf1 RENAME TO alt_ts_conf2;  -- failed (name conflict)
-- ERROR:  text search configuration "alt_ts_conf2" already exists in schema "alt_nsp1"