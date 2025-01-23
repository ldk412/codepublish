
-- @owner:ruanxiaodong
-- @testpoint: 创建角色，添加option选项，测试是否为auditadmin

-- step1: 创建角色，添加 auditadmin; expect: 成功
DROP ROLE IF EXISTS r_role_0013_1;
CREATE ROLE r_role_0013_1 PASSWORD 'xiaxia@123';

-- step2: 通过系统表查询是否为管理员; expect: 成功
SELECT rolname, rolsuper FROM pg_authid WHERE rolname = 'r_role_0013_1';

-- step3: 创建角色，添加 noauditadmin; expect: 成功
DROP ROLE IF EXISTS r_role_0013_2;
CREATE ROLE r_role_0013_2 PASSWORD 'xiaxia@123';

-- step4: 通过系统表查询是否为管理员; expect: 成功
SELECT rolname, rolsuper FROM pg_authid WHERE rolname = 'r_role_0013_2';

-- step5: 清理环境; expect: 成功
DROP ROLE r_role_0013_1;
DROP ROLE r_role_0013_2;