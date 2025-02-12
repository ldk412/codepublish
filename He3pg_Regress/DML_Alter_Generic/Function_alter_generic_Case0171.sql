-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 验证文本搜索解析器的模式和名称，成功
SELECT nspname, prsname
  FROM pg_ts_parser t, pg_namespace n
  WHERE t.prsnamespace = n.oid AND nspname like 'alt_nsp%'
  ORDER BY nspname, prsname;