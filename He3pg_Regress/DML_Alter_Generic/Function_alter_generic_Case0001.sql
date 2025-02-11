-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 清理环境，成功
SET client_min_messages TO 'warning';
DROP ROLE IF EXISTS regress_alter_generic_user1;
DROP ROLE IF EXISTS regress_alter_generic_user2;
DROP ROLE IF EXISTS regress_alter_generic_user3;
RESET client_min_messages;