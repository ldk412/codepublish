-- @owner: zhangshuai3
-- @testpoint: 创建用户,用户名长度测试，用户名已存在，合理报错

--创建用户，用户名等于63字节
drop user if exists test_user002gkhbvkgbkjtg87tgugrfuygnnkljlrfffgfcvgviuyhhmgvbvjh;
create user test_user002gkhbvkgbkjtg87tgugrfuygnnkljlrfffgfcvgviuyhhmgvbvjh login password 'Tt@123456';
--创建用户，用户名等于64字节,截断前63位，用户名已存在，报错
create user test_user002gkhbvkgbkjtg87tgugrfuygnnkljlrfffgfcvgviuyhhmgvbvjhk login password 'Tt@123456';
drop user if exists test_user002gkhbvkgbkjtg87tgugrfuygnnkljlrfffgfcvgviuyhhmgvbvjhk;
--删除用户
drop user if exists test_user002gkhbvkgbkjtg87tgugrfuygnnkljlrfffgfcvgviuyhhmgvbvjh;
