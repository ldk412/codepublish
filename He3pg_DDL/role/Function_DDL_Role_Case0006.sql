
-- @owner:ruanxiaodong
-- @testpoint: 修改角色名称;expect:成功
-- 删除角色（如果存在）
DROP ROLE IF EXISTS sys_role;

-- 创建角色，并赋予超级用户权限
CREATE ROLE sys_role WITH LOGIN SUPERUSER PASSWORD 'Bigdata@123';

-- 删除角色（如果存在）
DROP ROLE IF EXISTS jim;

-- 重命名角色
ALTER ROLE sys_role RENAME TO jim;

-- 删除角色（如果存在）
DROP ROLE IF EXISTS jim;