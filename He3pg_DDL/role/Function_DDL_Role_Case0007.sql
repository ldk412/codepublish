
-- @owner:ruanxiaodong
-- @testpoint: 修改XX角色 为系统管理员;expect:成功
-- 删除角色（如果存在）
DROP ROLE IF EXISTS sjk;

-- 创建角色，并赋予超级用户权限
CREATE ROLE sjk WITH LOGIN SUPERUSER PASSWORD 'Bigdata@123';

-- 修改角色权限，确保角色是超级用户
ALTER ROLE sjk WITH SUPERUSER;

-- 删除角色（如果存在）
DROP ROLE IF EXISTS sjk;
