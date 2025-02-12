-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 创建文本搜索字典，成功
DROP TEXT SEARCH DICTIONARY IF EXISTS alt_ts_dict1;
DROP TEXT SEARCH DICTIONARY IF EXISTS alt_ts_dict2;
DROP TEXT SEARCH DICTIONARY IF EXISTS alt_ts_dict3;
DROP TEXT SEARCH DICTIONARY IF EXISTS alt_ts_dict4;
CREATE TEXT SEARCH DICTIONARY alt_ts_dict1 (template=simple);
CREATE TEXT SEARCH DICTIONARY alt_ts_dict2 (template=simple);