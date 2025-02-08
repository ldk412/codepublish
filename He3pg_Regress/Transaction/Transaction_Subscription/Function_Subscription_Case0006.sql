Function_Subscription_Case0001.sql-- @testpoint: Regress, Function, Subscription
-- @owner: zhangtao

-- 创建订阅，预期失败：无效的连接字符串
CREATE SUBSCRIPTION testsub CONNECTION 'testconn' PUBLICATION testpub;  --fail