Function_Subscription_Case0009.sql-- @testpoint: Regress, Function, Subscription
-- @owner: zhangtao

-- 创建订阅，预期失败：必须是超级用户
SET SESSION AUTHORIZATION 'regress_subscription_user2';
CREATE SUBSCRIPTION testsub2 CONNECTION 'dbname=doesnotexist' PUBLICATION foo WITH (connect = false); --fail
SET SESSION AUTHORIZATION 'regress_subscription_user';