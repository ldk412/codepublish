-- @testpoint: Regress, Function, DML_conversion
-- @owner: xuhaixia 
-- 返回超级用户并删除用户，成功
RESET SESSION AUTHORIZATION;
DROP USER regress_conversion_user;