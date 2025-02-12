-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 更改文本搜索字典的所有者，预期成功
ALTER TEXT SEARCH DICTIONARY alt_ts_dict2 OWNER TO regress_alter_generic_user2;  -- failed (no role membership)