-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 验证转换的所有者和模式，成功
SELECT n.nspname, c.conname, a.rolname
  FROM pg_conversion c, pg_namespace n, pg_authid a
  WHERE c.connamespace = n.oid AND c.conowner = a.oid
    AND n.nspname IN ('alt_nsp1', 'alt_nsp2')
  ORDER BY nspname, conname;