-- @owner: fanfada
-- @testpoint: 数据库用户密码不能与用户名相同

--创建用户，数据库用户密码与用户名相同，合理报错
drop user if exists aOoC2MC_mt;
create user aOoC2MC_mt with password 'aOoC2MC_mt';

--删除用户
drop user if exists aOoC2MC_mt;
