-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 创建文本搜索模板，成功

DROP TEXT SEARCH TEMPLATE IF EXISTS alt_ts_temp2;
DROP TEXT SEARCH TEMPLATE IF EXISTS alt_ts_temp1;
CREATE TEXT SEARCH TEMPLATE alt_ts_temp1 (lexize=dsimple_lexize);
CREATE TEXT SEARCH TEMPLATE alt_ts_temp2 (lexize=dsimple_lexize);