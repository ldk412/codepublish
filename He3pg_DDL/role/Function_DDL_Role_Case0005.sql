
-- @owner:ruanxiaodong
-- @testpoint: 修改角色权限;expect:成功
-- 删除角色（如果存在）
DROP ROLE IF EXISTS miriam;

-- 创建角色，并赋予超级用户权限
CREATE ROLE miriam WITH LOGIN SUPERUSER PASSWORD 'Bigdata@123';

GRANT ALL PRIVILEGES ON DATABASE rxd_test TO miriam;

-- 删除角色（如果存在）
REASSIGN OWNED BY miriam TO postgres;
DROP OWNED BY miriam;
DROP ROLE miriam;