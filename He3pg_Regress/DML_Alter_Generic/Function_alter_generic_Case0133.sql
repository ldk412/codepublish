-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 重命名文本搜索字典，预期失败（不是所有者）
ALTER TEXT SEARCH DICTIONARY alt_ts_dict3 RENAME TO alt_ts_dict4;  -- failed (not owner)
-- ERROR:  must be owner of text search dictionary alt_ts_dict3