-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 验证文本搜索字典的模式和所有者，成功
SELECT nspname, dictname, rolname
  FROM pg_ts_dict t, pg_namespace n, pg_authid a
  WHERE t.dictnamespace = n.oid AND t.dictowner = a.oid
    AND n.nspname in ('alt_nsp1', 'alt_nsp2')
  ORDER BY nspname, dictname;