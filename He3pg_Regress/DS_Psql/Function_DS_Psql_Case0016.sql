-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- \gset 命令
select 10 as test01, 20 as test02, 'Hello' as test03 \gset pref01_
\echo :pref01_test01 :pref01_test02 :pref01_test03
-- 预期结果：成功，输出变量值
-- 10 20 Hello
