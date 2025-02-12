-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 更改文本搜索配置的模式，预期失败（不是所有者）
ALTER TEXT SEARCH CONFIGURATION alt_ts_conf3 SET SCHEMA alt_nsp2;  -- failed (not owner)
-- ERROR:  must be owner of text search configuration alt_ts_conf3