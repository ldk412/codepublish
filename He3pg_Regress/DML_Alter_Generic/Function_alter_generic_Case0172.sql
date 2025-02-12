-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong

-- 清理环境，成功
DROP OWNED BY regress_alter_generic_user3;
DROP OWNED BY regress_alter_generic_user2;
DROP OWNED BY regress_alter_generic_user1;
DROP USER if exists regress_alter_generic_user3;
DROP USER if exists regress_alter_generic_user2;
DROP USER if exists regress_alter_generic_user1;

SET client_min_messages TO 'warning';
DROP ROLE IF EXISTS regress_alter_generic_user1;
DROP ROLE IF EXISTS regress_alter_generic_user2;
DROP ROLE IF EXISTS regress_alter_generic_user3;
RESET client_min_messages;
DROP FOREIGN DATA WRAPPER IF EXISTS alt_fdw2 CASCADE;
-- NOTICE:  drop cascades to server alt_fserv2
DROP FOREIGN DATA WRAPPER IF EXISTS alt_fdw3 CASCADE;
-- NOTICE:  drop cascades to server alt_fserv3
DROP LANGUAGE IF EXISTS alt_lang2 CASCADE;
DROP LANGUAGE IF EXISTS alt_lang3 CASCADE;
DROP SCHEMA IF EXISTS alt_nsp1 CASCADE;
-- NOTICE:  drop cascades to 28 other objects
DROP SCHEMA IF EXISTS alt_nsp2 CASCADE;
-- NOTICE:  drop cascades to 9 other objects
DROP USER IF EXISTS regress_alter_generic_user1;
DROP USER IF EXISTS regress_alter_generic_user2;
DROP USER IF EXISTS regress_alter_generic_user3;