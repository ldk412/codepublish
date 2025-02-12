-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 更改文本搜索解析器的模式，成功
ALTER TEXT SEARCH PARSER alt_ts_prs2 SET SCHEMA alt_nsp2;   -- OK