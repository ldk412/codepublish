-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 更改文本搜索模板的模式，成功
ALTER TEXT SEARCH TEMPLATE alt_ts_temp2 SET SCHEMA alt_nsp2;    -- OK