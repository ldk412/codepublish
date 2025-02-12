-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 创建文本搜索配置，成功
DROP TEXT SEARCH CONFIGURATION IF EXISTS alt_ts_conf1;
DROP TEXT SEARCH CONFIGURATION IF EXISTS alt_ts_conf2;
CREATE TEXT SEARCH CONFIGURATION alt_ts_conf1 (copy=english);
CREATE TEXT SEARCH CONFIGURATION alt_ts_conf2 (copy=english);