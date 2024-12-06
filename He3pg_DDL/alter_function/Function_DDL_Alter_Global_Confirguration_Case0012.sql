

-- @testpoint: create week password dictionary 错误语法向系统表gs_global_config插入一条弱口,合理报错

--step1:向系统表gs_global_config插入一条弱口令反向语法 expect:合理报错
create weak password dictionary 'test_123A';
create weak password dictionary (test_123A);