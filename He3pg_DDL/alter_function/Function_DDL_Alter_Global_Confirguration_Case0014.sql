

-- @testpoint: create week password dictionary 错误语法向系统表gs_global_config插入多条弱口令,合理报错

--step1:向系统表gs_global_config插入多条弱口令反向用例 expect:合理报错
create weak password dictionary ('test_123A') ('test1_234W');
create weak password dictionary 'test_123A','test1_234W';
create weak password dictionary 'test_123A' 'test1_234W';