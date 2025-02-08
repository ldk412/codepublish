-- @testpoint: Regress, Function, Subscription
-- @owner: zhangtao


-- 创建订阅，成功：slot_name = NONE
CREATE SUBSCRIPTION testsub3 CONNECTION 'dbname=doesnotexist' PUBLICATION testpub WITH (slot_name = NONE, connect = false);

--清理环境
ALTER SUBSCRIPTION testsub3 SET (slot_name = NONE);
DROP SUBSCRIPTION testsub3;