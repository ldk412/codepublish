-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 重命名文本搜索字典，预期失败（名称冲突）
ALTER TEXT SEARCH DICTIONARY alt_ts_dict1 RENAME TO alt_ts_dict2;  -- failed (name conflict)
-- ERROR:  text search dictionary "alt_ts_dict2" already exists in schema "alt_nsp1"