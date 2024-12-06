

-- @testpoint: create week password dictionary 语法向系统表gs_global_config插入多条弱口令,部分测试点合理报错

--step1:向系统表gs_global_config插入多条弱口令 expect:成功
create weak password dictionary ('test_123A'),('test1_234W');

--step2:查询系统表 expect:返回含新插入弱口令
select * from gs_global_config;

--step3:使用新插入的弱口令创建用户 expect:合理报错
drop user if exists u_alter_global_configuration_0013_1;
create user u_alter_global_configuration_0013_1 with password 'test_123A';
drop user if exists u_alter_global_configuration_0013_2;
create user u_alter_global_configuration_0013_2 with password 'test1_234W';

--step4:清理环境 expect:成功
drop weak password dictionary;

--step5:查询系统表 expect:返回不含新插入弱口令
select * from gs_global_config;