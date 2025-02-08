-- @testpoint: Regress, Function, Subscription
-- @owner: zhangtao

-- 创建订阅，预期失败：没有连接
CREATE SUBSCRIPTION testsub PUBLICATION foo;  --fail