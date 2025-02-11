-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例105：清理测试表和测试角色，成功
RESET ROLE;
REVOKE ALL ON key_desc FROM regress_insert_other_user;
REVOKE ALL ON key_desc_1 FROM regress_insert_other_user;
DROP ROLE regress_insert_other_user;
DROP TABLE key_desc, key_desc_1;

