-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 重命名文本搜索解析器，预期失败（名称冲突）
ALTER TEXT SEARCH PARSER alt_ts_prs1 RENAME TO alt_ts_prs2; -- failed (name conflict)
-- ERROR:  text search parser "alt_ts_prs2" already exists in schema "alt_nsp1"