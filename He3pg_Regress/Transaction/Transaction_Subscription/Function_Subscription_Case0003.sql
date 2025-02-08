-- @testpoint: Regress, Function, Subscription
-- @owner: zhangtao

-- 创建订阅，预期失败：没有发布
CREATE SUBSCRIPTION testsub CONNECTION 'foo';  --fail