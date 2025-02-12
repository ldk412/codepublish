-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例97：清理测试表，成功
ALTER TABLE mlparted DROP COLUMN d;
TRUNCATE mlparted;

