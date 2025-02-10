-- @testpoint: Regress, Function, Drop_if_exists
-- @owner: zhangtao 
-- 用例描述：测试DROP USER、DROP ROLE、DROP GROUP的IF EXISTS选项

-- 创建用户、角色和组，成功
CREATE USER regress_test_u1;
CREATE ROLE regress_test_r1;
CREATE GROUP regress_test_g1;

-- 尝试删除不存在的用户，失败
DROP USER regress_test_u2;  --fail

-- 尝试删除不存在的用户，成功
DROP USER IF EXISTS regress_test_u3, regress_test_u2;

-- 删除用户，成功
DROP USER regress_test_u1;

-- 尝试删除不存在的角色，失败
DROP ROLE regress_test_r2; --fail

-- 尝试删除不存在的角色，成功
DROP ROLE IF EXISTS regress_test_r3, regress_test_r2;

-- 删除角色，成功
DROP ROLE regress_test_r1;

-- 尝试删除不存在的组，失败
DROP GROUP regress_test_g2;  --fail

-- 尝试删除不存在的组，成功
DROP GROUP IF EXISTS regress_test_g3, regress_test_g2;

-- 删除组，成功
DROP GROUP regress_test_g1;