
-- @owner:ruanxiaodong
-- @testpoint: 创建角色，添加option选项，poladmin

-- step1: 创建角色，添加 poladmin; expect: 成功
DROP ROLE IF EXISTS r_role_0014_1;
CREATE ROLE r_role_0014_1 PASSWORD 'xiaxia@123';

-- step2: 通过系统表查询是否为管理员; expect: 成功
SELECT rolname, rolsuper FROM pg_authid WHERE rolname = 'r_role_0014_1';

-- step3: 创建角色，添加 nopoladmin; expect: 成功
DROP ROLE IF EXISTS r_role_0014_2;
CREATE ROLE r_role_0014_2 PASSWORD 'xiaxia@123';

-- step4: 通过系统表查询是否为管理员; expect: 成功
SELECT rolname, rolsuper FROM pg_authid WHERE rolname = 'r_role_0014_2';

-- step5: 清理环境; expect: 成功
DROP ROLE r_role_0014_1;
DROP ROLE r_role_0014_2;