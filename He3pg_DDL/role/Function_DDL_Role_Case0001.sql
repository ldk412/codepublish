-- @owner:ruanxiaodong
-- @testpoint: 创建角色；expect:成功
drop ROLE if exists sys_role;
CREATE ROLE sys_role WITH CREATEDB LOGIN PASSWORD 'Bigdata@123';
drop ROLE if exists sys_role;
