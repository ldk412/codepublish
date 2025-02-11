-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例119：清理测试表和测试角色，成功
REVOKE ALL ON inserttest3 FROM regress_coldesc_role;
REVOKE ALL ON brtrigpartcon FROM regress_coldesc_role;
DROP ROLE regress_coldesc_role;
DROP TABLE inserttest3;
DROP TABLE brtrigpartcon;
DROP FUNCTION brtrigpartcon1trigf();

