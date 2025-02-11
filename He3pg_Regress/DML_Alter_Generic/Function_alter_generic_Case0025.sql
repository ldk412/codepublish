-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 验证转换的所有者和模式，成功
SELECT n.nspname, c.conname, a.rolname
  FROM pg_conversion c, pg_namespace n, pg_authid a
  WHERE c.connamespace = n.oid AND c.conowner = a.oid
    AND n.nspname IN ('alt_nsp1', 'alt_nsp2')
  ORDER BY nspname, conname;

-- 清理环境，成功
DROP OWNED BY regress_alter_generic_user3;
DROP OWNED BY regress_alter_generic_user2;
DROP OWNED BY regress_alter_generic_user1;
DROP USER if exists regress_alter_generic_user3;
DROP USER if exists regress_alter_generic_user2;
DROP USER if exists regress_alter_generic_user1;
DROP SCHEMA alt_nsp1;
DROP SCHEMA alt_nsp2;

SET client_min_messages TO 'warning';
DROP ROLE IF EXISTS regress_alter_generic_user1;
DROP ROLE IF EXISTS regress_alter_generic_user2;
DROP ROLE IF EXISTS regress_alter_generic_user3;
RESET client_min_messages;