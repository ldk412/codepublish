-- @testpoint: Regress, Function, Subscription
-- @owner: zhangtao

--删除角色，清理环境，预期成功
RESET SESSION AUTHORIZATION;
DROP ROLE regress_subscription_user;
DROP ROLE regress_subscription_user2;
DROP ROLE regress_subscription_user_dummy;
