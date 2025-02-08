-- @testpoint: Regress, Function, Subscription
-- @owner: zhangtao

-- 创建订阅，成功
CREATE SUBSCRIPTION testsub CONNECTION 'dbname=doesnotexist' PUBLICATION testpub WITH (connect = false);


-- 修改订阅，预期失败：无效的选项
ALTER SUBSCRIPTION testsub SET (create_slot = false);  --fail

--清理环境
ALTER SUBSCRIPTION testsub SET (slot_name = NONE);
DROP SUBSCRIPTION testsub;