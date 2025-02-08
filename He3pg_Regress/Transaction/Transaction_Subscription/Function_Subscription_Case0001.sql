-- @testpoint: Regress, Function, Subscription
-- @owner: zhangtao

-- 创建角色，成功
CREATE ROLE regress_subscription_user LOGIN SUPERUSER;
CREATE ROLE regress_subscription_user2;
CREATE ROLE regress_subscription_user_dummy LOGIN NOSUPERUSER;