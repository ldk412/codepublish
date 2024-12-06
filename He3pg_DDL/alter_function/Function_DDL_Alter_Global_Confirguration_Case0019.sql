

-- @testpoint: 重复向系统表插入同一条弱口令

--step1:重复向系统表插入同一条弱口令 expect:成功
create weak password dictionary ('test_123A');
create weak password dictionary ('test_123A');

--step2:查询系统表 expect:返回只含一条新插入弱口令
select * from gs_global_config;

--step3:清理环境 expect:成功
drop weak password dictionary;

--step4:查询系统表 expect:返回不含新插入弱口令
select * from gs_global_config;