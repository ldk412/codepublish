-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 更改文本搜索字典的模式，预期失败（不是所有者）
ALTER TEXT SEARCH DICTIONARY alt_ts_dict3 SET SCHEMA alt_nsp2;  -- failed (not owner)
-- ERROR:  must be owner of text search dictionary alt_ts_dict3