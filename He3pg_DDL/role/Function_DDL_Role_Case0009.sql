
-- @owner:ruanxiaodong
-- @testpoint: 角色名长度测试。创建角色名等于63字节的角色，再创建名字的前63位和之前的角色名相同的角色，合理报错角色名已经存在

-- Step 1: 创建角色，角色名等于 63 字节；预期：成功
DROP ROLE IF EXISTS r_role_0009aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa;
CREATE ROLE r_role_0009aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa PASSWORD 'Test@123';

-- Step 2: 创建角色，角色名等于 64 字节；预期：截断前 63 位，角色名已存在，报错
-- 尝试创建角色，角色名等于 64 字节
CREATE ROLE r_role_0009aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaab PASSWORD 'Test@123';

-- 清理环境：删除角色
DROP ROLE IF EXISTS r_role_0009aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaab;

-- 再次尝试创建角色，角色名等于 64 字节
CREATE ROLE r_role_0009aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaab PASSWORD 'Test@123';

-- Step 3: 清理环境；预期：成功
DROP ROLE r_role_0009aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa;