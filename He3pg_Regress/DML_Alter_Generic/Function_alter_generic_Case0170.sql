-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 更改文本搜索解析器的模式，预期失败（名称冲突）
ALTER TEXT SEARCH PARSER alt_ts_prs2 SET SCHEMA alt_nsp2;   -- failed (name conflict)
-- ERROR:  text search parser "alt_ts_prs2" already exists in schema "alt_nsp2"