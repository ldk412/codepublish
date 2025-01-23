
-- @owner:ruanxiaodong
-- @testpoint: 创建角色，添加option选项，测试角色是否允许流复制或设置系统为备份模式

-- step1: 创建角色，添加 replication; expect: 成功
DROP ROLE IF EXISTS r_role_0016_1;
CREATE ROLE r_role_0016_1 WITH REPLICATION PASSWORD 'xiaxia@123';

-- step2: 通过系统表查询是否为一个复制的角色; expect: 成功
SELECT rolname, rolreplication FROM pg_authid WHERE rolname = 'r_role_0016_1';

-- step3: 创建角色，省略 replication; expect: 成功
DROP ROLE IF EXISTS r_role_0016_2;
CREATE ROLE r_role_0016_2 WITH PASSWORD 'xiaxia@123';

-- step4: 通过系统表查询是否为一个复制的角色; expect: 成功
SELECT rolname, rolreplication FROM pg_authid WHERE rolname = 'r_role_0016_2';

-- step5: 清理环境; expect: 成功
DROP ROLE r_role_0016_1;
DROP ROLE r_role_0016_2;