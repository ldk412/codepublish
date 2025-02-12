-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 验证文本搜索模板的模式和名称，成功
SELECT nspname, tmplname
  FROM pg_ts_template t, pg_namespace n
  WHERE t.tmplnamespace = n.oid AND nspname like 'alt_nsp%'
  ORDER BY nspname, tmplname;