-- @owner: fanfada
-- @testpoint: 数据库用户密码不能与用户名相同

--创建用户，数据库用户密码与用户名相同，成功，因为创建用户名称有大写的，存在pg里面也是小写的，而合法的密码要求必须由大写字母，所以不会出现用户名和密码相同
drop user if exists aOoC2MC_mt;
create user aOoC2MC_mt with password 'aOoC2MC_mt';

create user fadaDD_02399 with password 'fadaDD_02399';

--删除用户
drop user if exists aOoC2MC_mt;
