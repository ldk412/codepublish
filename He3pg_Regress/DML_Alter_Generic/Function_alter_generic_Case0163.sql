-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 更改文本搜索模板的模式，预期失败（名称冲突）
ALTER TEXT SEARCH TEMPLATE alt_ts_temp2 SET SCHEMA alt_nsp2;    -- failed (name conflict)
-- ERROR:  text search template "alt_ts_temp2" already exists in schema "alt_nsp2"