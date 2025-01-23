
-- @owner:ruanxiaodong
-- @testpoint: 创建一个是超级用户的角色;expect:成功
drop ROLE if exists sjk;
CREATE ROLE sjk WITH LOGIN SUPERUSER PASSWORD 'Bigdata@123';
drop ROLE if exists sjk;