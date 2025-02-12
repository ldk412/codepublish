-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 重命名文本搜索配置，成功
DROP TEXT SEARCH CONFIGURATION IF EXISTS alt_ts_conf4;
ALTER TEXT SEARCH CONFIGURATION alt_ts_conf1 RENAME TO alt_ts_conf4;  -- OK