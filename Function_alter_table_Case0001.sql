-- @testpoint: Regress, Function, alter_table
-- @owner: ruanxiaodong
-- 清理环境，删除可能存在的用户和表
SET client_min_messages TO 'warning';
DROP ROLE IF EXISTS regress_alter_table_user1;
RESET client_min_messages;
CREATE USER regress_alter_table_user1;