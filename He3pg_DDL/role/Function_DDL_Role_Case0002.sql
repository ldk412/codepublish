-- @testpoint: 创建角色并设置登录密码;expect:成功
-- @owner:ruanxiaodong
drop ROLE if exists manager;
CREATE ROLE manager with password 'Bigdata@123';
drop ROLE if exists manager;
