-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 重命名文本搜索模板，预期失败（名称冲突）
ALTER TEXT SEARCH TEMPLATE alt_ts_temp1 RENAME TO alt_ts_temp2; -- failed (name conflict)
-- ERROR:  text search template "alt_ts_temp2" already exists in schema "alt_nsp1"