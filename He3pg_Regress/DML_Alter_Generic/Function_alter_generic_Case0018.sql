-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 验证函数和聚合函数的所有者和模式，成功
SELECT n.nspname, proname, prorettype::regtype, prokind, a.rolname
  FROM pg_proc p, pg_namespace n, pg_authid a
  WHERE p.pronamespace = n.oid AND p.proowner = a.oid
    AND n.nspname IN ('alt_nsp1', 'alt_nsp2')
  ORDER BY nspname, proname;